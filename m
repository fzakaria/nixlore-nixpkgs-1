From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Fri, 08 Aug 2025 21:35:42 +0000
Message-ID: <411958.c3169363662@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3169363662
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=# SELECT COUNT(*) >= 0 AS ok FROM pg_shmem_allocations_numa;
 ok 
----
 t
(1 row)
```

Looks correct to me (done on a fresh install in the home dir of the builder user). Can send an update to my report upstream by tomorrow.
