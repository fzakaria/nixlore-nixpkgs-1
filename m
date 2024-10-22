From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimripper: init at 3.0.2
Date: Tue, 22 Oct 2024 22:38:44 +0000
Message-ID: <350452.rc1811525716@nixpkgs.nixlore.dev>
In-Reply-To: <350452.patch.7bed071f472a@nixpkgs.nixlore.dev>
References: <350452@nixpkgs.nixlore.dev> <350452.patch.7bed071f472a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350452#discussion_r1811525716
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimripper/package.nix b/pkgs/by-name/gr/grimripper/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps})
> +  '';
> +
> +  meta = {
> +    descripton = "Graphical Audio CD ripper and encoder (fork of Asunder)";

```suggestion
    description = "Graphical Audio CD ripper and encoder (fork of Asunder)";
```
