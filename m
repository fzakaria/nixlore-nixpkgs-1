From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Sun, 11 Aug 2024 14:45:17 +0000
Message-ID: <318614.c2282784783@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2282784783
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `&` works fine as a separator, tested with https://gist.github.com/SomeoneSerge/80f63f35e60fa7b5e037829b001233a3#file-test-stdenv-nix

```
❯ nix-build test-stdenv.nix -A test-concat-to -A test-concat-strings-sep
/nix/store/783gjjz2qbp4y4wrmch4a2hih1ljjih0-test-concat-to
/nix/store/abcx2fas7p5i2v5zd1rsgldblwjhqkfi-test-concat-strings-sep
```


@wolfgangwalther @tie we need a decision on `printf -v`/`concatStringsSepTo`
