From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Thu, 11 Apr 2024 14:08:34 +0000
Message-ID: <297572.rc1561087179@nixpkgs.nixlore.dev>
In-Reply-To: <297572.rc1560930262@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.rc1560930262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1561087179
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "katawa-shoujo-re-engineered";
> +  version = "1.4.4";
> +
> +  src = fetchFromGitHub {
> +    /*
> +      # alternative source:

Is there a way to specify alternative sources in a way that nix falls back to the alternative if the main one is not reachable?
