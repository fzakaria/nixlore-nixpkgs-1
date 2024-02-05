From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Mon, 05 Feb 2024 15:54:46 +0000
Message-ID: <286518.c1927313929@nixpkgs.nixlore.dev>
In-Reply-To: <286518@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#issuecomment-1927313929
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in the examples you want to add `.drv` at the end of all derivations:
```
nix-repl> lib.getLib pkgs.openssl     
«derivation /nix/store/plq8ixzschp4njfz95l0pvghx859y6qk-openssl-3.0.7.drv»
```
