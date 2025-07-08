From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.torch-bin: future-1.0.0 not supported for Python 3.13
Date: Tue, 08 Jul 2025 22:01:36 +0000
Message-ID: <411725.c3050412126@nixpkgs.nixlore.dev>
In-Reply-To: <411725@nixpkgs.nixlore.dev>
References: <411725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411725#issuecomment-3050412126
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed (on `master` for now):
```
gaetan in 🌐 cuda in nixpkgs on  master
❮ nix-build -A python313Packages.torch-bin
/nix/store/ff5x0px6lypmmjpgk1lgfmhyrbc5466i-python3.13-torch-2.7.1
```
