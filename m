From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 18:46:33 +0000
Message-ID: <425528.rc2208354733@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.ead87fee93cb@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.ead87fee93cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2208354733
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15220,6 +15220,8 @@ with pkgs;
>  
>    xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
>  
> +  xfox = callPackage ../by-name/xf/xfox { };
> +

```suggestion
```
