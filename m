From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 10:17:54 +0000
Message-ID: <305256.rc1572154507@nixpkgs.nixlore.dev>
In-Reply-To: <305256.rc1572152226@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.rc1572152226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572154507
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -66,13 +66,18 @@ let
>          inherit composer composer-local-repo-plugin;
>          inherit (finalAttrs) patches pname src vendorHash version;
>  
> +        php = phpDrv;

That's unclear to me yet, I was awaiting from you to confirm this. I'm a bit lost with those `finalAttrs` and `previousAttrs`. Can you help?
