From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5: fix cross compilation
Date: Fri, 02 May 2025 07:21:36 +0000
Message-ID: <399981.r2811339491@nixpkgs.nixlore.dev>
In-Reply-To: <399981@nixpkgs.nixlore.dev>
References: <399981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399981#pullrequestreview-2811339491
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by building with https://github.com/NixOS/nixpkgs/pull/401980

- [x] pkgs.xcb-imdkit
- [x] pkgs.fcitx5
- [x] pkgsCross.riscv64.imdkit
- [x] pkgsCross.riscv64.fcitx5

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
