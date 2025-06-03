From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauerbraten: fix build
Date: Tue, 03 Jun 2025 19:55:54 +0000
Message-ID: <413010.rc2124802274@nixpkgs.nixlore.dev>
In-Reply-To: <413010.patch.8b1388d74fa5@nixpkgs.nixlore.dev>
References: <413010@nixpkgs.nixlore.dev> <413010.patch.8b1388d74fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413010#discussion_r2124802274
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sauerbraten/package.nix b/pkgs/by-name/sa/sauerbraten/package.nix
> @@ -8,9 +8,12 @@
>    copyDesktopItems,
>  
>    # buildInputs
> +  libGL,
> +  libGLU,

`libGLU` is unnecessary
```suggestion
```
