From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: init at 0-unstable-2025-06-23
Date: Sun, 22 Jun 2025 11:11:45 +0000
Message-ID: <418817.rc2160303258@nixpkgs.nixlore.dev>
In-Reply-To: <418817.rc2160296406@nixpkgs.nixlore.dev>
References: <418817@nixpkgs.nixlore.dev> <418817.rc2160296406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418817#discussion_r2160303258
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruijn/generated.nix b/pkgs/by-name/br/bruijn/generated.nix
> @@ -0,0 +1,75 @@
> [...]
> +  process,
> +  random,
> +  time,
> +}:
> +mkDerivation {
> +  pname = "bruijn";
> +  version = "0.1.0.0";
> +  src = fetchzip {

The file is auto generated (see the update script, same approach as in nix-output-monitor iirc). The url used here is the same fetchFromGitHub would use
