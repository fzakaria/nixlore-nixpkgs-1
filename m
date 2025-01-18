From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Sat, 18 Jan 2025 02:27:40 +0000
Message-ID: <374457.c2599478928@nixpkgs.nixlore.dev>
In-Reply-To: <374457@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#issuecomment-2599478928
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A haskellPackages.reflex-dom
/nix/store/ab8pq0lz0j2pc6mc40i905b1v19yy7k3-reflex-dom-0.6.3.2

$ nix-build -A pkgsCross.ghcjs.haskell.packages.ghc910.reflex-dom 
/nix/store/9g4zy7n8g55w45mccyy34vq754gl4hw1-reflex-dom-0.6.3.2
```
