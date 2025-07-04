From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trzsz-ssh: init at 0.1.22
Date: Fri, 04 Jul 2025 04:52:43 +0000
Message-ID: <417517.rc2184382064@nixpkgs.nixlore.dev>
In-Reply-To: <417517.patch.de5e0637d544@nixpkgs.nixlore.dev>
References: <417517@nixpkgs.nixlore.dev> <417517.patch.de5e0637d544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417517#discussion_r2184382064
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "SSH client designed as a drop-in replacement for the openssh client";
> +    homepage = "https://github.com/trzsz/trzsz-ssh";

```suggestion
    homepage = "https://github.com/trzsz/trzsz-ssh";
    changelog = "https://github.com/trzsz/trzsz-ssh/releases/tag/${finalAttrs.src.tag}";
```
