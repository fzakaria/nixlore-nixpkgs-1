From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sat, 03 May 2025 23:51:51 +0000
Message-ID: <403889.rc2072486067@nixpkgs.nixlore.dev>
In-Reply-To: <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072486067
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    homepage = "https://rvc4.docs.luxonis.com/software/tools/oakctl";
> +    # Note: Should it be redistributable?
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.all;
> +    mainProgram = "oakctl";
> +    maintainers = with lib.maintainers; [ phodina ];
> +  };
> +})

```suggestion
}
```
