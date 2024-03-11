From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rep-grep: init at 0-unstable-2024-02-06
Date: Mon, 11 Mar 2024 14:53:19 +0000
Message-ID: <294896.rc1519859686@nixpkgs.nixlore.dev>
In-Reply-To: <294896.rc1519190644@nixpkgs.nixlore.dev>
References: <294896@nixpkgs.nixlore.dev> <294896.rc1519190644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294896#discussion_r1519859686
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rep-grep/package.nix b/pkgs/by-name/re/rep-grep/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "rep-grep";
> +    rev = "10510d47e392cb9d30a861c69f702fd194b3fa88";
> +    hash = "sha256-/dH+mNtNHaYFndVhoqmz4Sc3HeemoQt1HGD98mb9Qhw=";
> +  };
> +
> +  cargoHash = "sha256-ch+RMLc+xogL0gkrnw+n+bmUVIcixdPTaNPHPuJ0/EI=";
> +
> +  meta = with lib; {

See same comment on [`ren-find`](https://github.com/NixOS/nixpkgs/pull/294894#discussion_r1519190212)
