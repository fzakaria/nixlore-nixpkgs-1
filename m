From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatprints: init at 1.1.4
Date: Tue, 18 Mar 2025 18:14:32 +0000
Message-ID: <373546.rc2001707559@nixpkgs.nixlore.dev>
In-Reply-To: <373546@nixpkgs.nixlore.dev>
References: <373546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373546#discussion_r2001707559
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beatprints/default.nix b/pkgs/development/python-modules/beatprints/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pylette,
> +  lrclibapi,
> +  fonttools,
> +  questionary,
> +  rich,
> +  toml,
> +}:
> +buildPythonPackage rec {

Since you mention this is an application it should go in pkgs/by-name and use buildPythonApplication.
