From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lshw-gui: init at 02.20
Date: Fri, 12 Apr 2024 16:46:39 +0000
Message-ID: <302060.rc1562831568@nixpkgs.nixlore.dev>
In-Reply-To: <302060.patch.6c11b11517f4@nixpkgs.nixlore.dev>
References: <302060@nixpkgs.nixlore.dev> <302060.patch.6c11b11517f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302060#discussion_r1562831568
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -717,6 +717,8 @@ with pkgs;
>  
>    inspec = callPackage ../tools/misc/inspec { };
>  
> +  lshw-gui = callPackage ../by-name/ls/lshw/package.nix { withGUI = true; };

```suggestion
  lshw-gui = lshw.override { withGUI = true; };
```
