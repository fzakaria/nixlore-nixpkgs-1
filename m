From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sat, 10 May 2025 06:46:09 +0000
Message-ID: <405548.rc2082963889@nixpkgs.nixlore.dev>
In-Reply-To: <405548.rc2081621221@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev> <405548.rc2081621221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#discussion_r2082963889
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amulet-core/default.nix b/pkgs/development/python-modules/amulet-core/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    amulet-nbt
> +    amulet-leveldb
> +    pymctranslate
> +    lz4
> +    (portalocker.overridePythonAttrs (_: {

Yes, of course you would need to check that the application works properly / review the breaking changes in the libraries.
