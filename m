From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 14:46:51 +0000
Message-ID: <279789.c2064075337@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2064075337
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I've created and [tested](https://github.com/nazarewk-iac/nix-configs/commit/048a47256c8275a7b2afaa88e8ed23e0855845ec) in my configs `edido` script which applies (selected) `video=` and complete `drm.edid_firmware=` kernel parameters during runtime. It loads `/proc/cmdline` automatically unless you pass it arguments directly.
