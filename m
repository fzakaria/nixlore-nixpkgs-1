From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: 0.17.2 -> 0.24.18
Date: Sat, 24 Aug 2024 17:37:09 +0000
Message-ID: <336887.c2308466847@nixpkgs.nixlore.dev>
In-Reply-To: <336887@nixpkgs.nixlore.dev>
References: <336887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336887#issuecomment-2308466847
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/00raa9m95cjc6iafn442y2j1y4z6lrni-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/tursodatabase/libsql/archive/libsql-server-v0.24.18g.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
```

Hmm, that's not good
