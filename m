From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{exchange-calendars,pyluach}: init
Date: Tue, 29 Apr 2025 22:36:50 +0000
Message-ID: <387403.rc2067519799@nixpkgs.nixlore.dev>
In-Reply-To: <387403.patch.b52c9f78925d@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev> <387403.patch.b52c9f78925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403#discussion_r2067519799
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyluach/default.nix b/pkgs/development/python-modules/pyluach/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [ beautifulsoup4 ];
> +
> +  pythonImportsCheck = [ "pyluach" ];
> +
> +  meta = with lib; {
> +    description = "Library for dealing with Hebrew (Jewish) calendar dates.";

`description` [should not end with punctuation](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)
