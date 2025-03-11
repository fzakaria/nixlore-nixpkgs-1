From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marble-marcher-ce: 1.4.5 -> 1.4.6, cleanup
Date: Tue, 11 Mar 2025 10:37:42 +0000
Message-ID: <388928.rc1988934631@nixpkgs.nixlore.dev>
In-Reply-To: <388928.patch.88b2678476d2@nixpkgs.nixlore.dev>
References: <388928@nixpkgs.nixlore.dev> <388928.patch.88b2678476d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388928#discussion_r1988934631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marble-marcher-ce/package.nix b/pkgs/by-name/ma/marble-marcher-ce/package.nix
> @@ -1,79 +1,87 @@
> [...]
> -    makeWrapper
> -    copyDesktopItems
> -  ];
> +
>    installFlags = [ "DESTDIR=$(out)" ];
>  
> -  prePatch = ''
> +  prePatch =

```suggestion
  postPatch =
```
