From: "Familex" <Familex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium suddenly installed on system update
Date: Sun, 11 Aug 2024 23:23:36 +0000
Message-ID: <334008.c2282922732@nixpkgs.nixlore.dev>
In-Reply-To: <334008@nixpkgs.nixlore.dev>
References: <334008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334008#issuecomment-2282922732
X-GitHub-Login: Familex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found it (by directly disabling option), it was stylix, it has `programs.chromium.enable = true` by default... (https://github.com/danth/stylix/blob/5853f1a8bd072f2ebabfc3de3973084353cf6f1e/modules/chromium/nixos.nix)
