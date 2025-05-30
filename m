From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libspiel: init at 1.0.3
Date: Fri, 30 May 2025 18:23:16 +0000
Message-ID: <372795.rc2116392823@nixpkgs.nixlore.dev>
In-Reply-To: <372795.patch.f1058aaaf8ef@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev> <372795.patch.f1058aaaf8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795#discussion_r2116392823
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speech-provider-espeak/package.nix b/pkgs/by-name/sp/speech-provider-espeak/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "speech-provider-espeak";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "project-spiel";
> +    repo = "speech-provider-espeak";
> +    rev = "SPEECH_PROVIDER_ESPEAK_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}}";

`}}` -> `}`
