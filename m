From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ox: 0.6.7 -> 0.6.10
Date: Sat, 09 Nov 2024 00:46:07 +0000
Message-ID: <354280.rc1835180280@nixpkgs.nixlore.dev>
In-Reply-To: <354280.rc1834991453@nixpkgs.nixlore.dev>
References: <354280@nixpkgs.nixlore.dev> <354280.rc1834991453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354280#discussion_r1835180280
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ox/default.nix b/pkgs/applications/editors/ox/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    hash = "sha256-UFNOW/INV/65C6UysKi9lGw+PIj2NXF6ejG5UY702/I=";
> +    hash = "sha256-7PaAcVatm/gqeZRuzCjoF6ZGDP6mIjDTuhmJQ5wt7x8=";
>    };
>  
> -  cargoHash = "sha256-sy/RNMXJn5k9qw0ghCQA7PqZokpDw0xns4abwa938Gk=";
> +  cargoHash = "sha256-2Jk8uDiTGUQqLOOQVlYm5R7qQXIqP0PkFvv5E5qTzT0=";
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.AppKit ];

Thank you for the suggestion, I didn't know the tread. 
Applied the changes in https://github.com/NixOS/nixpkgs/pull/354280/commits/0b94b53f034019c24d8d5345b78fdaf3a88b222b 🙏
