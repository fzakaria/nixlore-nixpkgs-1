From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwalkingpad: init at 0.1-git.556bca7
Date: Thu, 15 Feb 2024 11:48:36 +0000
Message-ID: <289023.rc1490891944@nixpkgs.nixlore.dev>
In-Reply-To: <289023.patch.061831c67a31@nixpkgs.nixlore.dev>
References: <289023@nixpkgs.nixlore.dev> <289023.patch.061831c67a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289023#discussion_r1490891944
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qwalkingpad/default.nix b/pkgs/applications/misc/qwalkingpad/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "qwalkingpad";
> +  version = "0.1-git.556bca7";
> +
> +  src = fetchFromGitHub {
> +    owner = "DorianRudolph";
> +    repo = "QWalkingPad";
> +    rev = "556bca7e610c863aab33f9b8d66f98b574272fac";

Note that this revision hasn't been accepted into their repository just yet (https://github.com/DorianRudolph/QWalkingPad/pull/7) but it's the only revision that's packagable with Nix. Maybe we should wait for them to check it out before moving forward with this?
