From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mountns: init at 0.1.1
Date: Sun, 01 Jun 2025 09:26:58 +0000
Message-ID: <412779.rc2118936520@nixpkgs.nixlore.dev>
In-Reply-To: <412779.patch.5a212a94417c@nixpkgs.nixlore.dev>
References: <412779@nixpkgs.nixlore.dev> <412779.patch.5a212a94417c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412779#discussion_r2118936520
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_mountns/package.nix b/pkgs/by-name/pa/pam_mountns/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pam_mountns";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eduarrrd";
> +    repo = "pam_mountns";
> +    rev = "v${version}";

Done, thanks.
