From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.libpwquality: fix build
Date: Sat, 23 Nov 2024 13:32:32 +0000
Message-ID: <355674.c2495481369@nixpkgs.nixlore.dev>
In-Reply-To: <355674@nixpkgs.nixlore.dev>
References: <355674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355674#issuecomment-2495481369
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the changes. Locally it matched up with the cache for normal `libpwquality`

```
❯ nix-build -A libpwquality
these 7 paths will be fetched (4.71 MiB download, 16.10 MiB unpacked):
  /nix/store/cmz6rc3nsj4rrjmnh6j1489xsbc1jylb-audit-4.0
  /nix/store/j5a19q46zvyrqvsq5h0c4yny8kvgpb86-cracklib-2.10.0
  /nix/store/kkkh9nb7sfscipjqlcvjpr7b2vzkprhg-db-4.8.30
  /nix/store/g1gq0g1x9z28yyd0x6yh5hvdz4csyyd9-libpwquality-1.4.5
  /nix/store/b2yjwap9qxnbvrnb20zy0l45ss9hc1k7-libpwquality-1.4.5-lib
  /nix/store/w47qirkm40jxlwndipwavi1mgg78d6y3-libxcrypt-4.4.36
  /nix/store/73wvk8fiijn56769hzhn7r0nplwy9v9i-linux-pam-1.6.1
copying path '/nix/store/j5a19q46zvyrqvsq5h0c4yny8kvgpb86-cracklib-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cmz6rc3nsj4rrjmnh6j1489xsbc1jylb-audit-4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kkkh9nb7sfscipjqlcvjpr7b2vzkprhg-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/w47qirkm40jxlwndipwavi1mgg78d6y3-libxcrypt-4.4.36' from 'https://cache.nixos.org'...
copying path '/nix/store/73wvk8fiijn56769hzhn7r0nplwy9v9i-linux-pam-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b2yjwap9qxnbvrnb20zy0l45ss9hc1k7-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/g1gq0g1x9z28yyd0x6yh5hvdz4csyyd9-libpwquality-1.4.5' from 'https://cache.nixos.org'...
/nix/store/g1gq0g1x9z28yyd0x6yh5hvdz4csyyd9-libpwquality-1.4.5
```

Fingers crossed we can get this in before wrapping up ZHF :slightly_smiling_face: 

I'm thinking to do the proper cleanup next time libpwquality (or systemd) gets a version bump
