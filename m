From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Thu, 21 Nov 2024 17:51:03 +0000
Message-ID: <303669.rc1852605719@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1852437274@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1852437274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1852605719
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,32 +1,98 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "openstenoproject";
> +        repo = "plover_stroke";
> +        rev = "${version}";
> +        sha256 = "sha256-A75OMzmEn0VmDAvmQCp6/7uptxzwWJTwsih3kWlYioA=";
> +      };
> +
> +      meta = with lib; {

The attribute is at the end of the derivation
