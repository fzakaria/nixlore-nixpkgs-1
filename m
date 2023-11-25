From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: init at 0.209.1
Date: Sat, 25 Nov 2023 17:22:33 +0000
Message-ID: <269630.rc1405179113@nixpkgs.nixlore.dev>
In-Reply-To: <269630.patch.66fbbcbf9fd2@nixpkgs.nixlore.dev>
References: <269630@nixpkgs.nixlore.dev> <269630.patch.66fbbcbf9fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269630#discussion_r1405179113
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +, unzip
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "databricks-cli";
> +  version = "0.209.1";
> +
> +  src = {

What about building from sources?
