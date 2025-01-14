From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Tue, 14 Jan 2025 13:00:51 +0000
Message-ID: <353386.rc1914774659@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.9305c76f0611@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.9305c76f0611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1914774659
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  hatchling,
> +}:
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "textual_autocomplete";
> +  version = "3.0.0a13";
> +  pyproject = true;
> +
> +  # Alpha versions of this packages are only available on Pypi for some reason

The current latest alpha source code is available on [the `version-two` branch](https://github.com/darrenburns/textual-autocomplete/tree/version-two)
