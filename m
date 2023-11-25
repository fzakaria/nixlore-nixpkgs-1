From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8cpp_4: init at 4.0.2
Date: Sat, 25 Nov 2023 01:55:39 +0000
Message-ID: <269374.rc1404702243@nixpkgs.nixlore.dev>
In-Reply-To: <269374.rc1404504813@nixpkgs.nixlore.dev>
References: <269374@nixpkgs.nixlore.dev> <269374.rc1404504813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269374#discussion_r1404702243
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41298,6 +41298,8 @@ with pkgs;
>  
>    utf8cpp = callPackage ../development/libraries/utf8cpp { };
>  
> +  utf8cpp_4 = callPackage ../development/libraries/utf8cpp/4.nix { };
> +

Actually it's not a new package, since `utf8cpp` is defined in `all-packages.nix`. Maybe we could move all of them to `pkg/by-name` later.
