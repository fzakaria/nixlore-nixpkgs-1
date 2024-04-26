From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: skip pre-releases in update script
Date: Fri, 26 Apr 2024 20:38:58 +0000
Message-ID: <307056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307056
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: skip pre-releases in update script

Avoids bot offering updates when in pre-release.
Currently there are packages in pre-release in: https://github.com/k3s-io/k3s/releases
Soon the bot will open a pre-release PR...

CC @euank @mic92 @yajo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/307056
base-commit: 0b868df4ced96400774414f5baf30b696215b98f
