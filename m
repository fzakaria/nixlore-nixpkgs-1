From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snoop: init at 0.4
Date: Sat, 19 Oct 2024 09:54:10 +0000
Message-ID: <346624.rc1807276676@nixpkgs.nixlore.dev>
In-Reply-To: <346624.patch.45039a6730fc@nixpkgs.nixlore.dev>
References: <346624@nixpkgs.nixlore.dev> <346624.patch.45039a6730fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346624#discussion_r1807276676
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snoop/package.nix b/pkgs/by-name/sn/snoop/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://gitlab.gnome.org/philippun1/snoop";
> +    changelog = "https://gitlab.gnome.org/philippun1/snoop/-/releases/${finalAttrs.version}";
> +    description = "search through file contents in a given folder";

```suggestion
    description = "Search through file contents in a given folder";
```
