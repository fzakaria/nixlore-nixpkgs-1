From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.6 -> 1.0.7
Date: Sun, 10 Nov 2024 14:16:53 +0000
Message-ID: <352913.rc1835706486@nixpkgs.nixlore.dev>
In-Reply-To: <352913.rc1835705032@nixpkgs.nixlore.dev>
References: <352913@nixpkgs.nixlore.dev> <352913.rc1835705032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352913#discussion_r1835706486
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -74,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "File system for mounting container images";
>      homepage = "https://github.com/containers/composefs";
>      changelog = "https://github.com/containers/composefs/releases/tag/v${finalAttrs.version}";
> -    license = with lib.licenses; [ gpl3Plus lgpl21Plus ];
> +    license = with lib.licenses; [ gpl2Only asl20 ];

See the PR description. The licence change applies to MOST of the code, but there is still some code with other licences. (presumable gpl2Plus is when you use it as a library, not any of the tooling)
