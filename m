From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump unl0kr to version 2.0.3
Date: Wed, 04 Sep 2024 17:05:08 +0000
Message-ID: <339575.rc1744142125@nixpkgs.nixlore.dev>
In-Reply-To: <339575.rc1744138666@nixpkgs.nixlore.dev>
References: <339575@nixpkgs.nixlore.dev> <339575.rc1744138666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339575#discussion_r1744142125
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unl0kr/package.nix b/pkgs/by-name/un/unl0kr/package.nix
> @@ -14,17 +14,19 @@
> [...]
> +    repo = "buffybox";
>      rev = finalAttrs.version;
>      fetchSubmodules = true;
> -    hash = "sha256-KPP4Ol1GCAWqdQYlNtKQD/jx8A/xuHdvKjcocPMqWa0=";
> +    hash = "sha256-Q7Omunv7stL9zKDrdDRGc2wrh0wNUdrroAAwk/RPXfE=";
>    };
>  
> +  # This should be migrated to the new branch ASAP. This has to be changed and stuff

I could but it would be an even higher bump and it would take me more time to change since unl0kr becomes a submodule
