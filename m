From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 05 Dec 2023 16:36:27 +0000
Message-ID: <267259.rc1415941225@nixpkgs.nixlore.dev>
In-Reply-To: <267259.rc1414657977@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev> <267259.rc1414657977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#discussion_r1415941225
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    python-gnupg
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "proton" ];
> +
> +  checkInputs = [
> +    pytest-cov

https://github.com/NixOS/nixpkgs/blob/933d7dc155096e7575d207be6fb7792bc9f34f6d/pkgs/tools/misc/remote-exec/default.nix#L37-L40

https://github.com/NixOS/nixpkgs/blob/933d7dc155096e7575d207be6fb7792bc9f34f6d/pkgs/development/python-modules/pastedeploy/default.nix#L22-L25

https://github.com/NixOS/nixpkgs/blob/933d7dc155096e7575d207be6fb7792bc9f34f6d/pkgs/development/python-modules/pdfplumber/default.nix#L31-L34

The option may be set in `pyproject.toml`, just do a `rg -- --cov`
