From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2024-03-08 -> 2024-07-09, modernize, nix 2.22
Date: Thu, 25 Jul 2024 04:51:16 +0000
Message-ID: <329477.c2249393383@nixpkgs.nixlore.dev>
In-Reply-To: <329477@nixpkgs.nixlore.dev>
References: <329477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329477#issuecomment-2249393383
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference:
```
Failure executing slapadd -F /build/yath-3457-SGFBje/tmp/UcRXsv/KLfkPBTHfz/slap.d -b dc=example -l /build/yath-3457-SGFBje/tmp/UcRXsv/KLfkPBTHfz/load.ldif.
( STDERR )  job 28    c-enabled. ...)
( STDERR )  job 28            STDOUT:
( STDERR )  job 28            d. ...)
( STDERR )  job 28    c-enabled. ...)
( STDERR )  job 28            STDERR:
( STDERR )  job 28            timeout
( STDERR )  job 28    c-enabled. ...)
(  DIAG  )  job 28    Seeded srand with seed '20240723' from local date.
( FAILED )  job 28    Hydra/Controller/User/ldap.t
< REASON >  job 28    Test script returned error (Err: 4)
< REASON >  job 28    No plan was declared, and no assertions were made.
```
Wonder if we should disable that too or if there's an easy way to fix it. Likely load-related, still seeing fails sometimes locally too when the machine is heavily loaded.
