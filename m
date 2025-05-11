From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pay-respects: modernize
Date: Sun, 11 May 2025 16:35:42 +0000
Message-ID: <406214.rc2083568301@nixpkgs.nixlore.dev>
In-Reply-To: <406214.patch.95f3b07d0685@nixpkgs.nixlore.dev>
References: <406214@nixpkgs.nixlore.dev> <406214.patch.95f3b07d0685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406214#discussion_r2083568301
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
> @@ -2,25 +2,31 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-+50MKpZgJqjuUvJeFFv8fMILkJ3cOAN7R7kmlR+98II=";
>    };
>  
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-TJP+GPkXwPvnBwiF0SCkn8NGz/xyrYjbUZKCbUUSqHQ=";
>  
> +  nativeCheckInputs = [ versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
