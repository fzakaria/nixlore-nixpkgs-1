From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Tue, 21 Jan 2025 08:53:04 +0000
Message-ID: <375328.rc1923307027@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1923297467@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1923297467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1923307027
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,68 +1,68 @@
>  /*
>    List of NixOS maintainers.
> -   ```nix

because the CI of this PR failed on the linter step and required running `nix-shell` && `nixfmt maintainers/maintainers-list.nix` (afterwards CI succeeded)
