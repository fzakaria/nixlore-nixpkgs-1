From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump unl0kr to version 2.0.3
Date: Wed, 04 Sep 2024 17:02:19 +0000
Message-ID: <339575.rc1744138666@nixpkgs.nixlore.dev>
In-Reply-To: <339575.patch.b95a801c9ae1@nixpkgs.nixlore.dev>
References: <339575@nixpkgs.nixlore.dev> <339575.patch.b95a801c9ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339575#discussion_r1744138666
X-GitHub-Login: Frontear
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

can you elaborate on what youre trying to warn about here? is it something you can accomplish in this PR?
