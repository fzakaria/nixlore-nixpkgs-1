From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Fri, 16 Aug 2024 12:59:42 +0000
Message-ID: <331071.rc1719810168@nixpkgs.nixlore.dev>
In-Reply-To: <331071.patch.f7b4d57421d6@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.patch.f7b4d57421d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1719810168
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -3,34 +3,18 @@
> [...]
> -, writeShellScript
>  , formats
> -, containerRuntimePath ? null
>  , configTemplate ? null
>  , configTemplatePath ? null
>  , libnvidia-container
>  , autoAddDriverRunpath
> +, tree

Leftover from debugging?
