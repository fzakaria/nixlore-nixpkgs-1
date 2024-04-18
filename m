From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Thu, 18 Apr 2024 01:40:56 +0000
Message-ID: <299648.rc1569779783@nixpkgs.nixlore.dev>
In-Reply-To: <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev> <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#discussion_r1569779783
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    buildInputs = with pkgs; [
> +      systemd
> +      libgcc
> +    ];
> +
> +    meta = with lib; {
> +        description = "Wayland fork of sxhkd";

for posterity: this is incorrect, swhkd is written in rust, sxhkd is written in C, they do not share a codebase, although they are meant to be compatible
