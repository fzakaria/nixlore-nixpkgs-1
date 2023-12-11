From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strelka: add aarch64-linux support
Date: Mon, 11 Dec 2023 12:38:01 +0000
Message-ID: <273382.c1849997884@nixpkgs.nixlore.dev>
In-Reply-To: <273382@nixpkgs.nixlore.dev>
References: <273382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273382#issuecomment-1849997884
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, forgot to paste `cmakeFlags`.

```
$ NIXPKGS_ALLOW_INSECURE=1 nix-build -A strelka
/nix/store/7j7zyd7bx3d9hfaxpc7zv1i20x14vbfc-strelka-2.9.10
```
