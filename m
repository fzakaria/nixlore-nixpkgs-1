From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-lfs: fix build on darwin
Date: Wed, 04 Dec 2024 16:01:47 +0000
Message-ID: <361797.c2517872684@nixpkgs.nixlore.dev>
In-Reply-To: <361797@nixpkgs.nixlore.dev>
References: <361797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361797#issuecomment-2517872684
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure of `update-python-libraries` is surely unrelated:
```
patching script interpreter paths in /nix/store/kj697m2n0la1bsd143apf7hg0blb61pw-update-python-libraries
/nix/store/kj697m2n0la1bsd143apf7hg0blb61pw-update-python-libraries: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/krnn565sxwdryj68a1y102y8k94igpgg-python3-3.12.7-env/bin/python3"
sed: couldn't open temporary file /nix/store/sedflgxs3: Operation not permitted
```
