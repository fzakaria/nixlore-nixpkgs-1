From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 04:12:04 +0000
Message-ID: <325495.rc1669659007@nixpkgs.nixlore.dev>
In-Reply-To: <325495.rc1669627414@nixpkgs.nixlore.dev>
References: <325495@nixpkgs.nixlore.dev> <325495.rc1669627414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325495#discussion_r1669659007
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  gamemodeSupport ? stdenv.isLinux,
> +}:
> +
> +let
> +  libnbtplusplus = fetchFromGitHub {
> +    owner = "PrismLauncher";
> +    repo = "libnbtplusplus";
> +    rev = "a5e8fd52b8bf4ab5d5bcc042b2a247867589985f";

nope, but i suggest - last commit, as i've built both prism launcher and pollymc with this option and got last commit from repo.
