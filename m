From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: init at 2.2.4
Date: Mon, 11 Nov 2024 08:22:07 +0000
Message-ID: <330051.rc1836119492@nixpkgs.nixlore.dev>
In-Reply-To: <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
References: <330051@nixpkgs.nixlore.dev> <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330051#discussion_r1836119492
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "hardinfo2";
> +  version = "2.1.12-unstable-2024-08-23";
> +
> +  src = fetchFromGitHub {
> +    owner = "hardinfo2";
> +    repo = "hardinfo2";
> +    rev = "260d4c58520ec38743b8ce6554c89cf622227e90"; # features fixes for nixos

There's a new release which contains those changes: https://github.com/hardinfo2/hardinfo2/releases/tag/release-2.2.4
