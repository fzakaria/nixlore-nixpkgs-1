From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 15:12:15 +0000
Message-ID: <350777.rc1840545900@nixpkgs.nixlore.dev>
In-Reply-To: <350777.patch.7d3f352bb5b1@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.patch.7d3f352bb5b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1840545900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19271,4 +19271,8 @@ with pkgs;
>    cantata = callPackage ../by-name/ca/cantata/package.nix {
>      ffmpeg = ffmpeg_6;
>    };
> +
> +  globalprotect-openconnect_2_withGui = callPackage ../by-name/gl/globalprotect-openconnect_2/package.nix {

```suggestion
  globalprotect-openconnect_2-gui = globalprotect-openconnect_2.override {
```
please don't put things at the end of the file but somewhere in the middle.
