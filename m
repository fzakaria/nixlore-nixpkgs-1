From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slskd: 0.21.3 -> 0.21.4
Date: Fri, 27 Sep 2024 23:49:16 +0000
Message-ID: <344958.r2334816182@nixpkgs.nixlore.dev>
In-Reply-To: <344958@nixpkgs.nixlore.dev>
References: <344958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344958#pullrequestreview-2334816182
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 344958` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- slskd
```console
$ nix-build nixpkgs -A slskd.passthru.tests
this derivation will be built:
  /nix/store/wgcgazp59ppcvflipyzfklrd7hr3nllg-slskd-0.21.4-test-version.drv
building '/nix/store/wgcgazp59ppcvflipyzfklrd7hr3nllg-slskd-0.21.4-test-version.drv'...
0.21.4 (0.21.4)
/nix/store/3xq8d8ar2a0qadvllvp8s3r62g2gfa88-slskd-0.21.4-test-version
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
