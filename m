From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fum: 0.4.3 -> 0.6.4
Date: Sun, 26 Jan 2025 16:33:30 +0000
Message-ID: <377029.rc1929814657@nixpkgs.nixlore.dev>
In-Reply-To: <377029.patch.ec5ca5a57ca7@nixpkgs.nixlore.dev>
References: <377029@nixpkgs.nixlore.dev> <377029.patch.ec5ca5a57ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377029#discussion_r1929814657
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fum/package.nix b/pkgs/by-name/fu/fum/package.nix
> @@ -11,16 +11,16 @@
> [...]
>      repo = "fum";
>      tag = "v${version}";
> -    hash = "sha256-VRcQWwO80xFn5A21yjRsGqnnWkhWfsJxxEiw78NWJPM=";
> +    hash = "sha256-vBn76s2ewLVVYhyXviQUmq+AzH6FSVdJaTEJQ2EPlM0=";
>    };
>  
> -  cargoHash = "sha256-GW3/SqQlEUTMtvOgnMGhcREOHz/V2qtjtCAzFFKMNb4=";
> +  cargoHash = "sha256-nuuvf/KSG5ecUZOYSPCP0m8u0+NMTQ3pAd9VqJF6Nos=";

Would you mind setting useFetchCargoVendor here and regenerating cargoHash? We're in the process of transitioning every package in Nixpkgs.
