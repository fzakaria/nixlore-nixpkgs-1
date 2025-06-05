From: "invertedEcho" <invertedEcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beammp-launcher: init at 2.4.0
Date: Thu, 05 Jun 2025 19:44:41 +0000
Message-ID: <413940.rc2130069338@nixpkgs.nixlore.dev>
In-Reply-To: <413940.patch.13446dc495e2@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev> <413940.patch.13446dc495e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940#discussion_r2130069338
X-GitHub-Login: invertedEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nlohmann_json,
> +  curl,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "beammp-launcher";
> +  version = "2.4.0";
> +
> +  meta = {

Yes, sure, why not.
