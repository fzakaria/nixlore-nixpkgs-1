From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proxmoxer: add pynacl to check inputs to fix tests
Date: Wed, 16 Oct 2024 07:58:33 +0000
Message-ID: <348945.rc1802556032@nixpkgs.nixlore.dev>
In-Reply-To: <348945.patch.4bf42ee2191a@nixpkgs.nixlore.dev>
References: <348945@nixpkgs.nixlore.dev> <348945.patch.4bf42ee2191a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348945#discussion_r1802556032
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
> @@ -36,6 +37,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      requests-toolbelt
>      responses
> +    pynacl

This was already with https://github.com/NixOS/nixpkgs/commit/50d865aa192645e10064173422b394a12aecdfea and is in `staging-next`.
