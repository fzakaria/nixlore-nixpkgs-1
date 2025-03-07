From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tkcon: init at 2.8
Date: Fri, 07 Mar 2025 23:36:56 +0000
Message-ID: <387843.rc1985844489@nixpkgs.nixlore.dev>
In-Reply-To: <387843.patch.eba009248c51@nixpkgs.nixlore.dev>
References: <387843@nixpkgs.nixlore.dev> <387843.patch.eba009248c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387843#discussion_r1985844489
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkcon/package.nix b/pkgs/by-name/tk/tkcon/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      exec = "tkcon";
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Enhanced Tcl/Tk Console for all Tk platforms";
> +    homepage = "https://github.com/bohagan1/TkCon";
> +    changelog = "https://raw.githubusercontent.com/bohagan1/TkCon/refs/heads/master/ChangeLog";

good try, not quite
```suggestion
    changelog = "https://github.com/bohagan1/TkCon/releases/tag/v${finalAttrs.version}";
```
