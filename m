From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: remove rob
Date: Mon, 19 Aug 2024 17:08:31 +0000
Message-ID: <335500.rc1722102794@nixpkgs.nixlore.dev>
In-Reply-To: <335500.patch.76038bfa6f7d@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev> <335500.patch.76038bfa6f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500#discussion_r1722102794
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opentracing-cpp/default.nix b/pkgs/development/libraries/opentracing-cpp/default.nix
> @@ -15,7 +21,6 @@ stdenv.mkDerivation rec {
>      description = "C++ implementation of the OpenTracing API";
>      homepage = "https://opentracing.io";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ rob ];
> +    maintainers = [ ];

This package should  be deleted.
