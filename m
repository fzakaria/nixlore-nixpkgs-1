From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: can't monitor Intel GPU usage
Date: Mon, 14 Jul 2025 07:17:25 +0000
Message-ID: <424986.c3068114224@nixpkgs.nixlore.dev>
In-Reply-To: <424986@nixpkgs.nixlore.dev>
References: <424986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424986#issuecomment-3068114224
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no bug here? Use `security.wrappers` to grant caps, example below:

https://github.com/NixOS/nixpkgs/blob/5d82cd9e7c6892569de0fda68920b7ab276001de/nixos/modules/hardware/video/intel-gpu-tools.nix#L19-L23
