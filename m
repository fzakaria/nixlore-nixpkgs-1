From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Thu, 26 Oct 2023 13:53:37 +0000
Message-ID: <263242.rc1373222134@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1372497949@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1372497949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1373222134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris_server/default.nix b/pkgs/development/python-modules/mpris_server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0.4.2";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    pname = "mpris_server";
> +    inherit version;
> +    hash = "sha256-p3nM80fOMtRmeKvOXuX40Fu9xH8gPgYyneXbUS678fE=";
> +  };

it looks like they pulled 0.4.3 for something unrelated to a failure in another package. probably just fine to leave as is. github is missing tags for all versions other than 0.4.3, so who knows if the 0.4.3 tag will get deleted at some point too.
