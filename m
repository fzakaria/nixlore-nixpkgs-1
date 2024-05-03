From: "sertel" <sertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Fri, 03 May 2024 07:31:06 +0000
Message-ID: <306981.rc1588838440@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1588833422@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1588833422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1588838440
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +(mkCoqDerivation {
> +  pname = "ssprove";
> +  owner = "SSProve";
> +
> +  inherit version;
> +  defaultVersion = with lib.versions; lib.switch [coq.coq-version mathcomp-ssreflect.version] [
> +    { cases = ["8.18" (range "2.1.0" "2.2.0")]; out = "0.2.0"; }

I did.
Thanks for paying attention!
