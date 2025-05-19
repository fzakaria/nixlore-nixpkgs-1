From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Mon, 19 May 2025 09:16:21 +0000
Message-ID: <408602.rc2095252572@nixpkgs.nixlore.dev>
In-Reply-To: <408602.rc2094927244@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev> <408602.rc2094927244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#discussion_r2095252572
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -33,6 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      just
>      libcosmicAppHook
> +    jq
> +    gnused

Was this just an oversight in the nix rust tooling or is there a technical reason why this isn't done?
