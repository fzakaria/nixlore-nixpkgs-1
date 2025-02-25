From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.4.1 -> 0.4.3
Date: Tue, 25 Feb 2025 18:25:27 +0000
Message-ID: <383529.rc1970321840@nixpkgs.nixlore.dev>
In-Reply-To: <383529.patch.398b55f900e5@nixpkgs.nixlore.dev>
References: <383529@nixpkgs.nixlore.dev> <383529.patch.398b55f900e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383529#discussion_r1970321840
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
> @@ -15,13 +15,13 @@
> [...]
>      owner = "veilid";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-/RdPq2rHs+lfB3odwO7yRGFi3j0INdJvbWccTsGO54g=";
> +    hash = "sha256-D6mfYiUj9W+2l/is/KkzwIQ1Erbapf5dl4uWGKd42r4=";
>    };
>  
>    cargoLock = {

Please set `useFetchCargoVendor = true` instead.
