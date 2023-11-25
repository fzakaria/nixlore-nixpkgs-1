From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Sat, 25 Nov 2023 17:50:47 +0000
Message-ID: <269686.rc1405186313@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1405186313
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31853,6 +31853,8 @@ with pkgs;
>  
>    welle-io = libsForQt5.callPackage ../applications/radio/welle-io { };
>  
> +  wfview = callPackage ../applications/radio/wfview { };

```suggestion
  wfview = libsForQt5.callPackage ../applications/radio/wfview { };
```
