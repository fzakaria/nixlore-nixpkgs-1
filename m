From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Tue, 29 Apr 2025 14:39:30 +0000
Message-ID: <378105.c2839185874@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2839185874
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yeah I read about that in another one of their CI scripts, but I didn't expect the unit tests to require downloads..
> 
> https://github.com/ProvableHQ/leo/blob/1da00819d0b6acc13e1fc342eb9cfc4c1d4299d5/.circleci/leo-new.sh#L5-L11

Yes, the parameters are coming from this crate here: https://github.com/ProvableHQ/snarkVM/tree/staging/parameters
I don't want to say more because I may say something wrong
