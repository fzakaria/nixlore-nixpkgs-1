From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sun, 01 Dec 2024 15:40:51 +0000
Message-ID: <323382.rc1864933745@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1864933745
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8305,7 +8305,69 @@ with pkgs;
>  
>    jenkins-job-builder = with python3Packages; toPythonApplication jenkins-job-builder;
>  
> -  kcc = libsForQt5.callPackage ../applications/graphics/kcc { };

@adfaure Did you rebase and pull in the additions in this file by accident perhaps?
