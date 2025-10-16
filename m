From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Thu, 16 Oct 2025 22:26:20 +0000
Message-ID: <416567.rc2437605716@nixpkgs.nixlore.dev>
In-Reply-To: <416567.rc2434187591@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev> <416567.rc2434187591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#discussion_r2437605716
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-wayland-extra/default.nix b/pkgs/development/python-modules/python-wayland-extra/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    black
> +    lxml
> +    pytest

(as discussed in the other comment, `pytest` listed as dependency, I moved it to `nativeCheckInputs` hope that's better)
