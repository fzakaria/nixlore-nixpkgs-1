From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: fix a blank space making update script not match nixfmt-rfc-styles
Date: Fri, 10 May 2024 23:38:46 +0000
Message-ID: <310700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310700
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: fix a blank space making update script not match nixfmt-rfc-styles

Caught issue after update script execution. Unfortunately, a bit late.

CC @wrmilling @yajo @euank @mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310700
base-commit: 602a9cec5beb1e76d75013ffcf2228c4f1475396
