From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.grpcio: 1.64.1 -> 1.66.1
Date: Sun, 27 Oct 2024 19:41:32 +0000
Message-ID: <351705.rc1818167963@nixpkgs.nixlore.dev>
In-Reply-To: <351705.rc1818165887@nixpkgs.nixlore.dev>
References: <351705@nixpkgs.nixlore.dev> <351705.rc1818165887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351705#discussion_r1818167963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
> @@ -1,36 +1,49 @@
> [...]
>    };
>  
>    outputs = [
>      "out"
>      "dev"
>    ];
>  
> +  build-dependencies = [

Definitely, it's an oversight. Fixed.
