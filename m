From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nanobind: disable check phase by default
Date: Thu, 27 Mar 2025 17:53:08 +0000
Message-ID: <393250.c2758960703@nixpkgs.nixlore.dev>
In-Reply-To: <393250@nixpkgs.nixlore.dev>
References: <393250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393250#issuecomment-2758960703
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage it does not seems to run the `pytest` suite on my side while building:
```
nix-build -A python3Packages.nanobind.passthru.tests.pytest
```
