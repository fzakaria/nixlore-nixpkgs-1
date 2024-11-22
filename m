From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add actionlint script and fix linting errors
Date: Fri, 22 Nov 2024 07:38:16 +0000
Message-ID: <358087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358087
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it might be worth adding this in future as a separate CI step, it seems overkill given how often it would need to run on nixpkgs (could be circumvented by filtering, but it would still add a check line in each PR). This script is also easier to run local.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358087
base-commit: 4c7a95cac9e8489b81e2e5b4d10b291e38ad01ae
