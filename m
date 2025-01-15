From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Wed, 15 Jan 2025 12:00:47 +0000
Message-ID: <357208.rc1916453443@nixpkgs.nixlore.dev>
In-Reply-To: <357208.patch.27d5c0175fa1@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.patch.27d5c0175fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r1916453443
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-machine-learning/default.nix b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
> @@ -82,6 +82,7 @@ buildPythonPackage rec {
>    ];
>  
>    meta = with lib; {
> +    broken = true;

Please add a comment explaining why it is broken
