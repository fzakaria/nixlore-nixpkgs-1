From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Thu, 19 Sep 2024 11:59:31 +0000
Message-ID: <314248.rc1766703641@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.dda629ddc87c@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.dda629ddc87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1766703641
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jp-zip-codes/package.nix b/pkgs/by-name/jp/jp-zip-codes/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "jp-zip-code";
> +  version = "0-unstable-2024-08-01";
> +
> +  src = fetchFromGitHub {

It might be a good idea to leave a small comment here, explaining why we're using a mirror. Just so the intent it is obvious to the reader.
