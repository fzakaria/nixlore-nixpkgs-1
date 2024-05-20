From: "youhaveme9" <youhaveme9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mov-cli: 1.5.4 -> 4.3.14
Date: Mon, 20 May 2024 12:34:02 +0000
Message-ID: <311026.c2120372432@nixpkgs.nixlore.dev>
In-Reply-To: <311026@nixpkgs.nixlore.dev>
References: <311026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311026#issuecomment-2120372432
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I have added all the required dependencies in the derivation but the packages `devgoldyutils` and `mov-cli-test` are undefined
> > 
> > 
> > They might be packages not defined in nixpkgs yet (or defined under another name) - try searching the pypi or source links in the repo to see if they're under another name.
> > If not, you'll have to first add those to nixpkgs before you can use them to complete this update.
> 
> I have checked, these packages are not defined in the nixpkgs yet. So, we have to add these first in nixpkgs.

I'm trying to add mov-cli-test to nixpkgs but it depends on mov-cli version >=4.2
The current version of mov-cli in nixpkgs is 1.5.4 which is causing build failure of mov-cli-test
```
> Checking runtime dependencies for mov_cli_test-1.1.5-py3-none-any.whl
>      - mov-cli>=4.2 not satisfied by version 1.5.7
```
Can you tell me what could be done to resolve this issue?
