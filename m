From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.yazi: Duplicate yazi-25.5.28 derivations when enabling programs.yazi.enable in NixOS 25.05
Date: Mon, 09 Jun 2025 12:17:20 +0000
Message-ID: <415094.c2955626342@nixpkgs.nixlore.dev>
In-Reply-To: <415094@nixpkgs.nixlore.dev>
References: <415094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415094#issuecomment-2955626342
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because of https://github.com/NixOS/nixpkgs/blob/3e3afe5174c561dee0df6f2c2b2236990146329f/nixos/modules/programs/yazi.nix#L109
