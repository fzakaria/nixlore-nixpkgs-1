From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.78.1 -> 2.78.3
Date: Sun, 10 Dec 2023 11:34:01 +0000
Message-ID: <273187.c1848938905@nixpkgs.nixlore.dev>
In-Reply-To: <273187@nixpkgs.nixlore.dev>
References: <273187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273187#issuecomment-1848938905
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine here on `x86_64-linux`:

```
$ nix build github:NixOS/nixpkgs/pull/273187/head#glib; realpath result*
/nix/store/hc11bdg8q1vcixdjkd7a6841sqg1s05n-glib-2.78.3-bin

$ nix build github:NixOS/nixpkgs/pull/273187/merge#glib; realpath result*
/nix/store/8fc7nidf5jaz8dsnays13fsvz7zsixgl-glib-2.78.3-bin
```

Might be a non-determinism of tests. I'll try a few rebuilds locally to trigger the failure. I wonder if `2.78.1` fails for you on some reruns.
