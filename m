From: "ItsProfessional" <ItsProfessional@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `security.pam.services.<name>.kwallet.autoStart`
Date: Thu, 08 May 2025 08:55:45 +0000
Message-ID: <405168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405168
X-GitHub-Login: ItsProfessional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option to pass `auto_start` to kwallet's PAM entry.
This had been discussed before, suggesting to add the `auto_start` and `force_run` options: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1485180532, but was put off at the time to be done in a separate PR.

Since then, the "forceRun" option has been added in this commit: https://github.com/NixOS/nixpkgs/commit/40748533919fdfbc4c11792c2e0541941a2b64a6, but `autoStart` was never added.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405168
