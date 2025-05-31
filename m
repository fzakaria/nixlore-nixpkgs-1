From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-6_2: init at 6.2.5
Date: Sat, 31 May 2025 07:12:40 +0000
Message-ID: <407143.rc2117450446@nixpkgs.nixlore.dev>
In-Reply-To: <407143.patch.a222c46d3c13@nixpkgs.nixlore.dev>
References: <407143@nixpkgs.nixlore.dev> <407143.patch.a222c46d3c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407143#discussion_r2117450446
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/6.2.nix b/pkgs/tools/misc/graylog/6.2.nix
> @@ -0,0 +1,10 @@
> +{ callPackage, lib, ... }:
> +let
> +  buildGraylog = callPackage ./graylog.nix { };
> +in
> +buildGraylog {
> +  version = "6.2.8";
> +  hash = "";

Missing `hash`, otherwise LGTM
