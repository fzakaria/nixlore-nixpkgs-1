From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add s3Bucket option
Date: Wed, 25 Oct 2023 13:50:56 +0000
Message-ID: <262806.rc1371800761@nixpkgs.nixlore.dev>
In-Reply-To: <262806.patch.c917559885f9@nixpkgs.nixlore.dev>
References: <262806@nixpkgs.nixlore.dev> <262806.patch.c917559885f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262806#discussion_r1371800761
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -363,12 +365,12 @@ let
>          ];
>  
>          # Only try loading the environmentFile if the dns challenge is enabled

Please update the comment or remove it :)
