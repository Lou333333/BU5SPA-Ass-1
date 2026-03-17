# ── 1. One-time setup ──────────────────────────────────────────────────────
install.packages(c("usethis", "gitcreds"))
library(usethis)
library(gitcreds)

# Set your Git identity
use_git_config(
  user.name  = "lou333333",
  user.email = "louboyd3@gmail.com"
)

# ── 2. Generate & store your GitHub token securely ─────────────────────────
# This opens GitHub in your browser - generate a token there, copy it
usethis::create_github_token()

# Paste your token when prompted (this stores it securely, NOT in your script)
gitcreds::gitcreds_set()

# ── 3. Connect your project to GitHub ──────────────────────────────────────
usethis::use_git()
usethis::use_github(private = FALSE)

# ── 4. Check status ────────────────────────────────────────────────────────
system("git status")
usethis::browse_github()