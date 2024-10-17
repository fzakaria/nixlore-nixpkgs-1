From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 00:23:01 +0000
Message-ID: <349169.rc1803939341@nixpkgs.nixlore.dev>
In-Reply-To: <349169.patch.5287eab07efe@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev> <349169.patch.5287eab07efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169#discussion_r1803939341
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fndov/nixedit";
> +    description = "A NixOS Multipurpose CLI/TUI Utility";
> +    license = licenses.gpl3;
> +    mainProgram = "nixedit";
> +    maintainers = [ maintainers.miyu ];
> +  };

```suggestion
    platforms = lib.platforms.linux;
  };
```
