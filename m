From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: fix crash at startup
Date: Tue, 20 Aug 2024 10:47:51 +0000
Message-ID: <335669.c2298555788@nixpkgs.nixlore.dev>
In-Reply-To: <335669@nixpkgs.nixlore.dev>
References: <335669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335669#issuecomment-2298555788
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested your MR using
```bash
nix-shell -I nixpkgs=https://github.com/Shawn8901/nixpkgs/archive/718275f83c549cf8e80333b92ef1964af8ee172b.tar.gz -p portfolio
```
and portfolio starts normally again. Thanks a lot!
