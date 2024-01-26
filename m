From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpicam-apps: init at 1.4.1
Date: Fri, 26 Jan 2024 08:16:37 +0000
Message-ID: <281803.rc1467338765@nixpkgs.nixlore.dev>
In-Reply-To: <281803.patch.91ff7ddef5c5@nixpkgs.nixlore.dev>
References: <281803@nixpkgs.nixlore.dev> <281803.patch.91ff7ddef5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281803#discussion_r1467338765
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rpicam-apps/default.nix b/pkgs/applications/misc/rpicam-apps/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "rpicam-apps";
> +  version = "1.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "raspberrypi";
> +    repo = pname;

pname has no relation to the repo name and should not be used this way.
