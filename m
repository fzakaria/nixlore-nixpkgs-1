From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tact: init at 1.6.7
Date: Fri, 25 Apr 2025 19:12:21 +0000
Message-ID: <401419.rc2060763461@nixpkgs.nixlore.dev>
In-Reply-To: <401419.rc2060469481@nixpkgs.nixlore.dev>
References: <401419@nixpkgs.nixlore.dev> <401419.rc2060469481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401419#discussion_r2060763461
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tact/package.nix b/pkgs/by-name/ta/tact/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "tact";
> +  version = "1.6.7";
> +  src = fetchFromGitHub {
> +    owner = "tact-lang";
> +    repo = "tact";
> +    tag = "v${version}";

Fixed, thank you
