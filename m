From: "ryota-ka" <ryota-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gei: 1.9.0 -> 1.11.0
Date: Thu, 19 Dec 2024 11:32:58 +0000
Message-ID: <366482.rc1891666114@nixpkgs.nixlore.dev>
In-Reply-To: <366482.patch.d1b63e603c1b@nixpkgs.nixlore.dev>
References: <366482@nixpkgs.nixlore.dev> <366482.patch.d1b63e603c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366482#discussion_r1891666114
X-GitHub-Login: ryota-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
> @@ -6,16 +6,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-6lEEeAYrMB9wwATsORuaS21wLOB+gq/od88FobSse50=";
> +    hash = "sha256-hUURXPKhiI3n1BrW8IzVVmPuJyO4AxM8D5uluaJXk+4=";
>    };
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;

`gh-gei` requires .NET SDK 8.0 since v1.11.0.
(see https://github.com/github/gh-gei/pull/1287)
