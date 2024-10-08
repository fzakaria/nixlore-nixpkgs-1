From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-identity: init at 1.1.1
Date: Tue, 08 Oct 2024 14:50:20 +0000
Message-ID: <340786.rc1792031666@nixpkgs.nixlore.dev>
In-Reply-To: <340786.patch.98722542d9a6@nixpkgs.nixlore.dev>
References: <340786@nixpkgs.nixlore.dev> <340786.patch.98722542d9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340786#discussion_r1792031666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-identity/package.nix b/pkgs/by-name/gi/git-identity/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "git-identity";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-u4lIW0bntaKrVUwodXZ8ZwWxSZtLuhVSUAbIj8jjcLw=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    ${lib.getExe ronn} --roff git-identity.1.ronn

```suggestion
    ronn --roff git-identity.1.ronn
```
