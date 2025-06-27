From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glab: 1.60.2 -> 1.61.0
Date: Fri, 27 Jun 2025 08:40:33 +0000
Message-ID: <420427.rc2171242112@nixpkgs.nixlore.dev>
In-Reply-To: <420427.patch.ef9cba938b8d@nixpkgs.nixlore.dev>
References: <420427@nixpkgs.nixlore.dev> <420427.patch.ef9cba938b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420427#discussion_r2171242112
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
> @@ -10,16 +10,16 @@
> [...]
>    pname = "glab";
> -  version = "1.60.2";
> +  version = "1.61.0";
>  
>    src = fetchFromGitLab {
>      owner = "gitlab-org";
>      repo = "cli";
>      rev = "v${finalAttrs.version}";

Perhaps it is the right moment to switch to `tag` in place of `rev` ?
