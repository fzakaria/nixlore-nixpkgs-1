From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.gpgme: fix build
Date: Wed, 24 Jan 2024 05:18:16 +0000
Message-ID: <281135.c1907395429@nixpkgs.nixlore.dev>
In-Reply-To: <281135@nixpkgs.nixlore.dev>
References: <281135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281135#issuecomment-1907395429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we have to vendor the patch after all:
```
building '/nix/store/972a323a17vq8dxphk0yfvvw4sdark7n-D545.diff.drv'...

trying https://files.gnupg.net/file/data/rbaxpebkyfbchg73llt2/PHID-FILE-bmkoy3pj2jjjwf7w6l54/D545.diff
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download D545.diff from any mirror
```
