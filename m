From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: fix version output and modernize package
Date: Sun, 14 Apr 2024 14:37:27 +0000
Message-ID: <299207.rc1564754985@nixpkgs.nixlore.dev>
In-Reply-To: <299207.patch.c4415d2272ec@nixpkgs.nixlore.dev>
References: <299207@nixpkgs.nixlore.dev> <299207.patch.c4415d2272ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299207#discussion_r1564754985
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/validator-nu/default.nix b/pkgs/tools/text/validator-nu/default.nix
> @@ -6,6 +6,8 @@
>  , python3
>  , stdenvNoCC
>  , lib
> +, testers
> +, validator-nu

Please drop the unused parameter.
