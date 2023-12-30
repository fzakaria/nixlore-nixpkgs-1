From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtsam: init at 4.2
Date: Sat, 30 Dec 2023 08:30:09 +0000
Message-ID: <277630.rc1438510807@nixpkgs.nixlore.dev>
In-Reply-To: <277630.patch.e29dbd9a5e4f@nixpkgs.nixlore.dev>
References: <277630@nixpkgs.nixlore.dev> <277630.patch.e29dbd9a5e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277630#discussion_r1438510807
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +, metis
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gtsam";
> +  version = "4.2";
> +
> +  src = fetchurl {

please use fetchFromGithub
