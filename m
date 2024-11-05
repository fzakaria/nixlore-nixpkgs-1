From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Tue, 05 Nov 2024 14:49:44 +0000
Message-ID: <294622.rc1829491859@nixpkgs.nixlore.dev>
In-Reply-To: <294622@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1829491859
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39617,6 +39617,7 @@ with pkgs;
>    vite = libsForQt5.callPackage ../applications/science/misc/vite { };
>  
>    xearth = callPackage ../applications/science/astronomy/xearth { };
> +

```suggestion
```
