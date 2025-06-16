From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Mon, 16 Jun 2025 03:47:31 +0000
Message-ID: <270763.c2975016909@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-2975016909
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever creates that file must fire *after* `postFixup` (I guess...):

```
....
  > rm: cannot remove '/nix/store/nxdp9clkiq80gq5kpw3cq3h40dj4g4ib-libtypec-0.6.1-dev/nix-support/propagated-build-inputs': No such file or directory.
```
