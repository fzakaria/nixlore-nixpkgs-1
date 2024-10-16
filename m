From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proxmoxer: add pynacl to check inputs to fix tests
Date: Wed, 16 Oct 2024 14:50:45 +0000
Message-ID: <348945.rc1803270501@nixpkgs.nixlore.dev>
In-Reply-To: <348945.rc1802556032@nixpkgs.nixlore.dev>
References: <348945@nixpkgs.nixlore.dev> <348945.rc1802556032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348945#discussion_r1803270501
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
> @@ -36,6 +37,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      requests-toolbelt
>      responses
> +    pynacl

Do you think this doesn't make sense to merge then? It's maybe a bit unfortunate that this will be broken until the next staging cycle completes.
