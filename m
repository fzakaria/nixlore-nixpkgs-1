From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:50:38 +0000
Message-ID: <396618.c2781653221@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#issuecomment-2781653221
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that @marcin-serwin has this in the `preCheck`, but I am not sure on how relevant it would be here:
> 
> ```
>     foundMakefile=1
>     checkFlagsArray+=(CC=$CC)
> ```

This was done because I was using the `check` target from the Makefile – since this version is writing the `checkPhase` manually it's not needed.
