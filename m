From: "idleberg" <idleberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsis: 3.06.1 -> 3.11
Date: Sun, 03 Nov 2024 09:11:50 +0000
Message-ID: <349866.c2453337770@nixpkgs.nixlore.dev>
In-Reply-To: <349866@nixpkgs.nixlore.dev>
References: <349866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349866#issuecomment-2453337770
X-GitHub-Login: idleberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get why it's still a mismatch

```sh
$ curl "https://deac-riga.dl.sourceforge.net/project/nsis/NSIS%203/3.10/nsis-3.10.zip?viasf=1" | sha256sum
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2303k  100 2303k    0     0  4942k      0 --:--:-- --:--:-- --:--:-- 4942k
fcdce3229717a2a148e7cda0ab5bdb667f39d8fb33ede1da8dabc336bd5ad110  -

 $ curl "https://deac-riga.dl.sourceforge.net/project/nsis/NSIS%203/3.10/nsis-3.10-src.tar.bz2?viasf=1" | sha256sum
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1770k  100 1770k    0     0  1332k      0  0:00:01  0:00:01 --:--:-- 1333k
11b54a6307ab46fef505b2700aaf6f62847c25aa6eebaf2ae0aab2f17f0cb297  -
```
