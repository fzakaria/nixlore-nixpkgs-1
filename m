From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Thu, 02 Nov 2023 00:18:37 +0000
Message-ID: <264463.c1789866174@nixpkgs.nixlore.dev>
In-Reply-To: <264463@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#issuecomment-1789866174
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg says
```
trying https://github.com/google/objax/pull/266/commits/3058f699dc2cd5184a9488962fb3763f905d4236.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 406
error: cannot download 3058f699dc2cd5184a9488962fb3763f905d4236.patch from any mirror
error: builder for '/nix/store/w8piy17dgxplgczz8lwi6f3ygj1fhlsy-3058f699dc2cd5184a9488962fb3763f905d4236.patch.drv' failed with exit code 1;
```
