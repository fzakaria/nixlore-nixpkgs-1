From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hedgedoc hardening regresses Sqlite backend
Date: Fri, 12 Jan 2024 21:31:30 +0000
Message-ID: <280588.c1889974970@nixpkgs.nixlore.dev>
In-Reply-To: <280588@nixpkgs.nixlore.dev>
References: <280588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280588#issuecomment-1889974970
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, the ownership of the backend database appears to be sensible:
```
# ls -ld /var/lib/codimd/db.codimd.sqlite
-rw-r--r-- 1 hedgedoc hedgedoc 10043392 Jan 12 21:15 /var/lib/codimd/db.codimd.sqlite

```
