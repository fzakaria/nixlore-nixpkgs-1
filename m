From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ks: init at 0.0.4
Date: Fri, 17 May 2024 10:01:30 +0000
Message-ID: <312401.rc1604683005@nixpkgs.nixlore.dev>
In-Reply-To: <312401@nixpkgs.nixlore.dev>
References: <312401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312401#discussion_r1604683005
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/ks/default.nix b/pkgs/os-specific/darwin/ks/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ks";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "loteoo";
> +    repo = pname;

usage of pname considered anti pattern https://github.com/NixOS/nixpkgs/issues/277994
