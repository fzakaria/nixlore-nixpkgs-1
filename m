From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Wed, 24 Jul 2024 14:50:25 +0000
Message-ID: <328247.rc1689962285@nixpkgs.nixlore.dev>
In-Reply-To: <328247.rc1685464137@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.rc1685464137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1689962285
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/binary-hashes.nix b/pkgs/development/python-modules/triton/binary-hashes.nix
> @@ -0,0 +1,37 @@
> [...]
> +# To add a new version, run "prefetch.sh 'new-version'" to paste the generated file as follows.
> +
> +version:
> +builtins.getAttr version {
> +  "3.0.0" = {
> +    x86_64-linux-38 = {
> +      name = "triton-3.0.0-cp38-cp38-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
> +      url = "https://files.pythonhosted.org/packages/ae/b2/048c9ecfdba0e6b0ae3c02eed2d9dd3e9e990a6d46da98555cf0c2232168/triton-3.0.0-cp312-cp312-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";

Sorry I'm being annoying, but can we do the bin hashes in a separate PR? It's such an obvious place to sneak in malware I wish we'd just ditched the whole thing...

TODO for myself:

- [ ] Confirm that installing from pytorch channels resolves into the pypi triton nowadayas
