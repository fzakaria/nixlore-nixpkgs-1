From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pym3u8downloader: init at 0.1.5
Date: Wed, 04 Dec 2024 09:35:51 +0000
Message-ID: <335463.rc1869068106@nixpkgs.nixlore.dev>
In-Reply-To: <335463.patch.835fa4c61020@nixpkgs.nixlore.dev>
References: <335463@nixpkgs.nixlore.dev> <335463.patch.835fa4c61020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335463#discussion_r1869068106
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pym3u8downloader/default.nix b/pkgs/development/python-modules/pym3u8downloader/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  pythonImportsCheck = [ "pym3u8downloader" ];
> +
> +  doCheck = false;
> +
> +  passthru = {
> +    tests = {
> +      # TODO(@ShamrockLee): Migrate to checkArgs after #272177 gets merged.

The linked PR was closed.
