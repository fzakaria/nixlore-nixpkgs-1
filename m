From: "cowboyai" <cowboyai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_wash-cli_0.24_=E2=86=92_0.29?=
Date: Mon, 24 Jun 2024 23:57:05 +0000
Message-ID: <322292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322292
X-GitHub-Login: cowboyai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: wash-cli
- Latest released version: 0.29
- Current version on the unstable channel: 0.24
- Current version on the stable/release channel: 0.24
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)
only 0.24->0.28 is available... https://github.com/NixOS/nixpkgs/pull/315370
for 0.29, the maintainers now have wash-cli as part of the mono-repo which will take a different approach to get the right part of the repository for wash-cli which is now in https://github.com/wasmCloud/wasmCloud/tree/main/crates/wash-cli
I don't know how to do this without a bunch of pre and postfetch nonsense, I am sure someone does.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322292
