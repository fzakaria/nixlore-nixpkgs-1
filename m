From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sat, 31 May 2025 14:19:24 +0000
Message-ID: <402198.rc2117894102@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2094087837@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2094087837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2117894102
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -242,6 +242,28 @@ let
>  
>          installPhase = "mv $buildRoot/.config $out";
>  
> +        doCheck = true;

Yeah, wherever you think is most appropriate. preFixup would also be fine. Could even add a custom phase but that's probably a bit much.
