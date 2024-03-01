From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Fri, 01 Mar 2024 22:30:32 +0000
Message-ID: <286685.rc1509638156@nixpkgs.nixlore.dev>
In-Reply-To: <286685.rc1508825819@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.rc1508825819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1509638156
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photonvision/package.nix b/pkgs/by-name/ph/photonvision/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +, nixosTests
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "photonvision";
> +  version = "2024.2.3";
> +
> +  src = lib.getAttr stdenv.hostPlatform.system {

What should the default be, though?
