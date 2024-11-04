From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-fast-export: 221024 -> 231118
Date: Mon, 04 Nov 2024 19:18:36 +0000
Message-ID: <353612.rc1828258959@nixpkgs.nixlore.dev>
In-Reply-To: <353612.patch.5dee69a240e4@nixpkgs.nixlore.dev>
References: <353612@nixpkgs.nixlore.dev> <353612.patch.5dee69a240e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353612#discussion_r1828258959
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fast-export/package.nix b/pkgs/by-name/gi/git-fast-export/package.nix
> @@ -1,22 +1,41 @@
> [...]
> +    hash = "sha256-JUy0t2yzd4bI7WPGG1E8L1topLfR5leV/WTU+u0bCyM=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/frej/fast-export/commit/a3d0562737e1e711659e03264e45cb47a5a2f46d.patch?full_index=1";
> +      hash = "sha256-vZOHnb5lXO22ElCK4oWQKCcPIqRyZV5axWfZqa84V1Y=";
> +    })

Should this patch be removed on the next version bump? If so could you add that as a comment?
