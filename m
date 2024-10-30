From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpb: init at 0.4.1
Date: Wed, 30 Oct 2024 07:54:27 +0000
Message-ID: <288955.rc1822057298@nixpkgs.nixlore.dev>
In-Reply-To: <288955.rc1822051586@nixpkgs.nixlore.dev>
References: <288955@nixpkgs.nixlore.dev> <288955.rc1822051586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288955#discussion_r1822057298
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21119,6 +21119,8 @@ with pkgs;
>  
>    ffms = callPackage ../development/libraries/ffms { };
>  
> +  ffpb = with python3Packages; toPythonApplication ffpb;

apologies, I made this package with the old formatter, I'll update the commit first thing in the morning with the required changes.
