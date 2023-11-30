From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] majima: init at 0.4.0
Date: Thu, 30 Nov 2023 20:17:26 +0000
Message-ID: <269405.rc1411215609@nixpkgs.nixlore.dev>
In-Reply-To: <269405.r1758373854@nixpkgs.nixlore.dev>
References: <269405@nixpkgs.nixlore.dev> <269405.r1758373854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269405#discussion_r1411215609
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/majima/default.nix b/pkgs/tools/security/majima/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "majima";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "gumball-overall";
> +    repo = pname;
> +    rev = "4ffe01b9b4a92b401ee1c76c5cefe1ba0f0812de";

Use a revision string based on version.
