From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Thu, 04 Apr 2024 09:43:46 +0000
Message-ID: <296713.c2036703418@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#issuecomment-2036703418
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for _such_ delay.

It's totally fine, no worries. It's cool to have a developer to chime in here :)

> etl binary is compiled with arch prefixes `etl.x86_64` for 64 bits and i386 for 32 bits. You need pak0.pk3, pak1.pk3, 0ak2.pk3 to run a game. They are under EULA and cannot be distributed within etl installation/archieve. You need to download 2.60b installer during etl install process so they can be extracted. Or manuall download

So you're basically telling me that the existing procedure is wrong?

I will evaluate and see if it is possible to download `2.60b` and extract it without user interactions. If it's possible, I will most probably do another refactoring.
