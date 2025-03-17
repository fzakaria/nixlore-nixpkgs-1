From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint.plugins.bgcode: init at 0.2.0
Date: Mon, 17 Mar 2025 07:36:38 +0000
Message-ID: <390591.rc1998103719@nixpkgs.nixlore.dev>
In-Reply-To: <390591.patch.4c8f16320891@nixpkgs.nixlore.dev>
References: <390591@nixpkgs.nixlore.dev> <390591.patch.4c8f16320891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390591#discussion_r1998103719
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybgcode/default.nix b/pkgs/development/python-modules/pybgcode/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildPythonPackage {
> +  inherit (libbgcode) version src meta buildInputs;
> +  pname = "pybgcode";
> +  pyproject = true;
> +
> +  dontUseCmakeConfigure = true;
> +  patches = [
> +    ./0001-build-update-py-build-cmake-to-0.4.2.patch

To be submitted to upstream
