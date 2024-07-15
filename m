From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 15 Jul 2024 12:13:14 +0000
Message-ID: <279789.c2228359080@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2228359080
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I have:
- dropped the runtime apply
- kept the `edido` script (can still be useful for reverting configs and changing them during runtime)
- [confirmed it's working](https://github.com/nazarewk-iac/nix-configs/commit/255e6213de9686bccc6ef016438faa7c40dce30e) with USB-C <> DP adapter in my laptop
