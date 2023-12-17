From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram --set PERL5LIB is incompatible with perl -T
Date: Sun, 17 Dec 2023 12:14:21 +0000
Message-ID: <263396.c1859154630@nixpkgs.nixlore.dev>
In-Reply-To: <263396@nixpkgs.nixlore.dev>
References: <263396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263396#issuecomment-1859154630
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it is manifesting as munin-cron error `Can't locate Date/Parse.pm in @INC (you may need to install the Date::Parse module)`, but I think it is the same cause.
