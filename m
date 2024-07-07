From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally-models: update model list
Date: Sun, 07 Jul 2024 18:47:06 +0000
Message-ID: <275319.c2212536401@nixpkgs.nixlore.dev>
In-Reply-To: <275319@nixpkgs.nixlore.dev>
References: <275319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275319#issuecomment-2212536401
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test these changes:

```sh
cd $(mktemp -d)
nix build github:NixOS/nixpkgs/7a224a74820245b0ae88c167227a29ac94f179e8#{translatelocally,translatelocally-models.es-en-tiny}
echo Hola | XDG_DATA_DIRS=$(pwd)/result-1/share ./result/bin/translateLocally -m es-en-tiny
```
