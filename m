From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Tue, 07 Jan 2025 00:38:41 +0000
Message-ID: <369304.c2574174656@nixpkgs.nixlore.dev>
In-Reply-To: <369304@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#issuecomment-2574174656
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is not good: `ensure-printers.service` errors, `cups.service` complains that `File "/nix/store/sg1cmrdpdj1z3h0s7d076g2jawmxfj2l-cups-progs/lib/cups/filter/epson-escpr-wrapper" not available: No
 such file or directory`, while `epson-escpr-wrapper` is only found inside a `/nix/store/d0rilfvqd699fkzl2r0n8g95c7pzb938-epson-escpr-1.8.6-1/store/26fb46gwc5sbd045nj3dxw4zqpml359i-cups-2.4.11/lib/cups/filter/` folder, so it looks like wrapper is putting a `store/` folder in escpr's `$out`
