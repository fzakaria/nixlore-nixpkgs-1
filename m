From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 1.3.1 -> 1.4.0
Date: Mon, 16 Dec 2024 15:00:50 +0000
Message-ID: <365556.rc1886970664@nixpkgs.nixlore.dev>
In-Reply-To: <365556.patch.11da4f30a081@nixpkgs.nixlore.dev>
References: <365556@nixpkgs.nixlore.dev> <365556.patch.11da4f30a081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365556#discussion_r1886970664
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -14,16 +14,16 @@
> [...]
> +    hash = "sha256-usLtf4qwKkn+lEYSQWCa1ap9h/52YYMVFDkpFJVD00k=";
>    };
>  
> -  cargoHash = "sha256-IksW8a6OGZzgEInX0P2sS/UMH8XaPRwXCesq7qxvURk=";
> +  cargoHash = "sha256-ZB18YbCdJpuu7qTXdHgs2IgDCoc3Hs/aDn4dzXmKI8c=";
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
>      darwin.apple_sdk_11_0.frameworks.Security

```suggestion
```
Thanks to the recent darwin sdk rework, these frameworks no longer have to be explicitly added.
