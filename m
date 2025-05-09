From: "Tibso" <Tibso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Fri, 09 May 2025 12:31:03 +0000
Message-ID: <405548.rc2081573854@nixpkgs.nixlore.dev>
In-Reply-To: <405548.rc2081503964@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev> <405548.rc2081503964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#discussion_r2081573854
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amulet-map-editor/default.nix b/pkgs/by-name/am/amulet-map-editor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "amulet_map_editor";
> +    hash = "sha256-3PSlIdsMWfmeGIBwktrR6pL+AbB5c/s3ZuBTMf05ST0=";
> +  };
> +
> +  buildInputs = with python3.pkgs; [
> +    setuptools

Should these changes also be done for the `python-modules`?

Also I noticed that for an application package, the filename should be `package.nix` and not `default.nix`, I will change that too.
