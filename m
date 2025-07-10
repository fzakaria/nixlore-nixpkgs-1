From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.holo-layer: init at 0-unstable-2025-06-13
Date: Thu, 10 Jul 2025 06:22:30 +0000
Message-ID: <423955.rc2196705601@nixpkgs.nixlore.dev>
In-Reply-To: <423955.rc2196676893@nixpkgs.nixlore.dev>
References: <423955@nixpkgs.nixlore.dev> <423955.rc2196676893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423955#discussion_r2196705601
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "manateelazycat";
> +    repo = "holo-layer";
> +    rev = "464b6996268a81fa3b524ced02a60fcc266f8965";
> +    hash = "sha256-uTxfnhtDybWx+Na4fj5TJuZh+tKoNuSZ03IR9ErvI7s=";
> +  };
> +
> +  buildInputs = [ python-env ];

I am not very familiar with Nix's `buildInputs` and I though the `python-env` won't be built if I do not add it into `buildInputs`.

Now I'd like to remove it.
