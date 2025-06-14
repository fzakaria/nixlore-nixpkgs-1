From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:05:40 +0000
Message-ID: <403839.rc2146806195@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134629209@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134629209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146806195
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/graph/test.nix b/lib/tests/modules/graph/test.nix
> @@ -0,0 +1,50 @@
> +let
> +  lib = import ../../..;
> +
> +  evaluation = lib.evalModules {
> +    modules = [

Okay, done.
