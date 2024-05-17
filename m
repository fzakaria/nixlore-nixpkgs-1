From: "youhaveme9" <youhaveme9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mov-cli: 1.5.4 -> 4.3.14
Date: Fri, 17 May 2024 09:38:48 +0000
Message-ID: <311026.c2117153232@nixpkgs.nixlore.dev>
In-Reply-To: <311026@nixpkgs.nixlore.dev>
References: <311026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311026#issuecomment-2117153232
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have added all the required dependencies in the derivation but the packages `devgoldyutils` and `mov-cli-test` are undefined
> 
> They might be packages not defined in nixpkgs yet (or defined under another name) - try searching the pypi or source links in the repo to see if they're under another name.
> 
> If not, you'll have to first add those to nixpkgs before you can use them to complete this update.

I have checked, these packages are not defined in the nixpkgs yet. So, we have to add these first in nixpkgs.
