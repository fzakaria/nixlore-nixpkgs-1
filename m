From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 01:46:37 +0000
Message-ID: <325926.r2167778410@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#pullrequestreview-2167778410
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no obvious problems, I just need some clarification around certain changes.

Due to the lack of computing power, I cannot currently compile any of these outputs, until the build farm does its job.

The only place of concern that I would like to test is the correct functioning of the LDAP extension, but I am entirely to blame for not having provided an automated test in time (as I had promised a long time ago in https://github.com/NixOS/nixpkgs/pull/286043#issuecomment-1928444665).
This is not a stopper, though, as any malfunctioning can be corrected in a future PR and the amount of people who depend on this functionality seems rather small.
