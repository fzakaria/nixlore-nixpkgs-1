From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] root: 6.34.02 -> 6.34.04
Date: Mon, 23 Dec 2024 04:20:05 +0000
Message-ID: <367549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367549
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also enables one more feature of ROOT (support of convolutions via fftw). Furthermore removes a patch related to building Clad from source that is not needed anymore thanks to
https://github.com/root-project/root/pull/17308.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/367549
base-commit: 1d3bf99c0be4f637107665a6eed6eee761cfb4af
