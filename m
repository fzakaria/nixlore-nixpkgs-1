From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: 22.0.12 -> 23.0.0
Date: Tue, 23 Jan 2024 02:20:30 +0000
Message-ID: <283033.c1905174227@nixpkgs.nixlore.dev>
In-Reply-To: <283033@nixpkgs.nixlore.dev>
References: <283033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283033#issuecomment-1905174227
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the package with the following command:

```sh
nix-build -A semantic-release https://github.com/r-ryantm/nixpkgs/archive/3c12db0bc3ccbc8cecbcd06f23b6950fa3c5fda1.tar.gz
```

And then calling the produced binary, returns the expected result:

```sh
> ./result/bin/semantic-release --version
23.0.0
```
