From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Wed, 30 Oct 2024 10:44:41 +0000
Message-ID: <343919.rc1822349109@nixpkgs.nixlore.dev>
In-Reply-To: <343919.rc1817981116@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.rc1817981116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1822349109
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +        [
> +          Accelerate
> +          CoreGraphics
> +          CoreVideo
> +        ]
> +      else
> +        [
> +          glibc

@Aleksanaa Done.
