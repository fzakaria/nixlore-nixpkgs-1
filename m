From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] perlPackages.{DBDODBC,GeometryAffineTransform,LogReport,MarpaR2,StringPrint,TermReadLinePerl,XMLCompile} init
Date: Sun, 16 Jun 2024 15:04:43 +0000
Message-ID: <286549.c2171733407@nixpkgs.nixlore.dev>
In-Reply-To: <286549@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549#issuecomment-2171733407
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like MarpaR2 fails to build on darwin due to

```
Marpa-R2> Error: no compiler detected to compile 'lib/Marpa/R2.c'.  Aborting
error: builder for '/nix/store/lpd5xzp90glpwb282aqsc6bblh7imkzr-perl5.36.3-Marpa-R2-8.000000.drv' failed with exit code 255;
```
