From: "DirectXMan12" <DirectXMan12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roon-server upstream switching versioning soon
Date: Wed, 26 Feb 2025 03:03:35 +0000
Message-ID: <385160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385160
X-GitHub-Login: DirectXMan12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roon upstream is switching their versioning scheme slightly, going from `2.0.XX-BBBB` to `2.XX.BBBB` (where `XX` is currently `47`, and `BBBB` is, say, `1507`), and the download url is changing forms slightly -- the file name goes from `RoonServer_linuxx64_20000BBBB.tar.bz2` to `RoonServer_linuxx64_20XX0BBBB.tar.bz2`.

this is currently just an issue for early access, but wanted to leave a note so that the next stable upgrader didn't have to play around with url formatting schemes like i did to figure out the right file name.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385160
