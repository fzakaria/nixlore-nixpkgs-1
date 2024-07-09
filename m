From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 04:52:14 +0000
Message-ID: <325495.rc1669701922@nixpkgs.nixlore.dev>
In-Reply-To: <325495.rc1669624144@nixpkgs.nixlore.dev>
References: <325495@nixpkgs.nixlore.dev> <325495.rc1669624144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325495#discussion_r1669701922
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pollymc-unwrapped";
> +  version = "8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fn2006";
> +    repo = "PollyMC";
> +    url = "https://github.com/fn2006/PollyMC/releases/download/8.0/PollyMC-8.0.tar.gz";

It *should* work. The github fetcher uses the `owner` and `repo` to construct itself a url to fetch from. It shouldn't be necessary to set it. The `rev` looks correct too.
