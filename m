From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinact: init at 0.1.2
Date: Tue, 17 Oct 2023 23:18:49 +0000
Message-ID: <261397.rc1362916408@nixpkgs.nixlore.dev>
In-Reply-To: <261397.rc1361054588@nixpkgs.nixlore.dev>
References: <261397@nixpkgs.nixlore.dev> <261397.rc1361054588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261397#discussion_r1362916408
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pinact/default.nix b/pkgs/development/tools/misc/pinact/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGo120Module
> +, testers
> +, pinact
> +}:
> +
> +buildGo120Module rec {

> suggestion: instead of `rec`, use `let ... in` bindings.

Why?
