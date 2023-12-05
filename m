From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 05 Dec 2023 21:37:52 +0000
Message-ID: <267259.rc1416307320@nixpkgs.nixlore.dev>
In-Reply-To: <267259.rc1414657977@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev> <267259.rc1414657977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#discussion_r1416307320
X-GitHub-Login: WolfangAukang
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

@pbsds can you please review if I did that correctly? I took the last case that applied to almost all of the components.
