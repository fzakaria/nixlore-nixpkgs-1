From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: fix build on darwin
Date: Sat, 04 Nov 2023 17:54:47 +0000
Message-ID: <265253.c1793507664@nixpkgs.nixlore.dev>
In-Reply-To: <265253@nixpkgs.nixlore.dev>
References: <265253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265253#issuecomment-1793507664
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265253` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- fusesoc
- fusesoc.dist
- yosys-bluespec

  4 packages failed to build:

- python310Packages.edalize
- python310Packages.edalize.dist
- python311Packages.edalize
- python311Packages.edalize.dist

  24 packages built:

- boolector
- glasgow
- glasgow.dist
- mcy
- python310Packages.amaranth
- python310Packages.amaranth-boards
- python310Packages.amaranth-boards.dist
- python310Packages.amaranth-soc
- python310Packages.amaranth-soc.dist
- python310Packages.amaranth.dist
- python310Packages.pyverilog
- python310Packages.pyverilog.dist
- python311Packages.amaranth
- python311Packages.amaranth-boards
- python311Packages.amaranth-boards.dist
- python311Packages.amaranth-soc
- python311Packages.amaranth-soc.dist
- python311Packages.amaranth.dist
- python311Packages.pyverilog
- python311Packages.pyverilog.dist
- symbiyosys
- verilog
- yosys
- yosys-synlig
