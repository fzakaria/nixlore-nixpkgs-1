From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: fix protoc used when cross-compiling
Date: Wed, 29 Jan 2025 19:52:54 +0000
Message-ID: <370155.r2582083562@nixpkgs.nixlore.dev>
In-Reply-To: <370155@nixpkgs.nixlore.dev>
References: <370155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370155#pullrequestreview-2582083562
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by building:
- [X] pkgs.monero-cli
- [X] pkgs.monero-gui
- [X] pkgs.opencv4
- [X] pkgsCross.riscv64.opencv4
- [X] pkgsCross.riscv64.protobuf_21
- [X] pkgsCross.riscv64.protobuf_23
- [X] pkgsCross.riscv64.protobuf_24
- [X] pkgsCross.riscv64.protobuf_25
- [X] pkgsCross.riscv64.protobuf_26
- [X] pkgsCross.riscv64.protobuf_27
- [X] pkgsCross.riscv64.protobuf_28
- [X] pkgsCross.riscv64.protobuf_29

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
