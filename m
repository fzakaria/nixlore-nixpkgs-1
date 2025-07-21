From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck-cli: fix missing `java.logging` module
Date: Mon, 21 Jul 2025 14:09:37 +0000
Message-ID: <423987.c3096946446@nixpkgs.nixlore.dev>
In-Reply-To: <423987@nixpkgs.nixlore.dev>
References: <423987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423987#issuecomment-3096946446
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After playing around with `java --list-modules` I found that the temurin JRE almost has every module that the original JDK has except those that are almost certainly not used during runtime.

> I guess you meant `[...] not used during buildtime.` ?

I meant that the temurin JRE doesn't have the modules that are "only used during build-time".
"only used during build-time" == "not used during run-time".



> @liberodark @TomaSajt I propose to merge this PR in the meantime to unbreak `rundeck-cli`. WDYT ?

I think we can merge it for now, sure, better than being broken.
We can change it later, if we want to.
