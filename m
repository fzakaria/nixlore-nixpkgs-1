From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-instafix: init at 0.2.1
Date: Wed, 20 Dec 2023 00:33:44 +0000
Message-ID: <275402.rc1432063643@nixpkgs.nixlore.dev>
In-Reply-To: <275402.rc1431766374@nixpkgs.nixlore.dev>
References: <275402@nixpkgs.nixlore.dev> <275402.rc1431766374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275402#discussion_r1432063643
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fixup/package.nix b/pkgs/by-name/gi/git-fixup/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  inherit
> +    (lib)
> +    licenses
> +    maintainers
> +    ;
> +
> +  version = "0.1.8";
> +  pname = "git-fixup";

Just an oversight, I suppose.
