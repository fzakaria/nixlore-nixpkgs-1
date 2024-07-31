From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.elm-extraction: init at 0.1.0
Date: Wed, 31 Jul 2024 05:27:15 +0000
Message-ID: <326305.rc1697918111@nixpkgs.nixlore.dev>
In-Reply-To: <326305.rc1682781171@nixpkgs.nixlore.dev>
References: <326305@nixpkgs.nixlore.dev> <326305.rc1682781171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326305#discussion_r1697918111
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/elm-extraction/default.nix b/pkgs/development/coq-modules/elm-extraction/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  domain = "github.com";
> +
> +  inherit version;
> +  defaultVersion = with versions; switch [coq.coq-version metacoq.version] [
> +    { cases = ["8.17" "1.3.1-8.17"]; out = "0.1.0"; }
> +    { cases = ["8.18" "1.3.1-8.18"]; out = "0.1.0"; }
> +    { cases = ["8.19" "1.3.1-8.19"]; out = "0.1.0"; }
> +  ] null;

Please note that metacoq has been updated to 1.3.2 in nixpkgs. How do you want to amend the derivation of elm-extraction?
