From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Sun, 17 Nov 2024 21:27:14 +0000
Message-ID: <356803.c2481598857@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2481598857
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that builds fine:
```
these 2 paths will be fetched (12.20 MiB download, 78.03 MiB unpacked):
  /nix/store/037bk67acx9nzl93g3py8nbahn6y1z1r-python3-3.12.6
  /nix/store/gb4k40nivspkylkg3pmqy2jmn3y3g1bp-python3.12-dnspython-2.6.1
copying path '/nix/store/037bk67acx9nzl93g3py8nbahn6y1z1r-python3-3.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/gb4k40nivspkylkg3pmqy2jmn3y3g1bp-python3.12-dnspython-2.6.1' from 'https://cache.nixos.org'...
/nix/store/gb4k40nivspkylkg3pmqy2jmn3y3g1bp-python3.12-dnspython-2.6.1

```
