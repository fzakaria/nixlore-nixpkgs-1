From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsts: init 5.0.3
Date: Thu, 26 Sep 2024 18:46:09 +0000
Message-ID: <344604.rc1777584447@nixpkgs.nixlore.dev>
In-Reply-To: <344604.r2332098664@nixpkgs.nixlore.dev>
References: <344604@nixpkgs.nixlore.dev> <344604.r2332098664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344604#discussion_r1777584447
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -105,6 +105,7 @@
>  , "graphql-cli"
>  , "graphql-language-service-cli"
>  , "grunt-cli"
> +, "gsts"

Please use `buildNpmPackage` instead. See #229475.
