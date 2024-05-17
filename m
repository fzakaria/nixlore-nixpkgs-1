From: "youhaveme9" <youhaveme9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mov-cli: 1.5.4 -> 4.3.14
Date: Fri, 17 May 2024 09:10:59 +0000
Message-ID: <311026.c2117100579@nixpkgs.nixlore.dev>
In-Reply-To: <311026@nixpkgs.nixlore.dev>
References: <311026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311026#issuecomment-2117100579
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your commit message should match `{packageName}: {oldVersion} -> {newVersion}`
> 
> Looks like this is a pretty significant bump, so many of the dependencies have changes - you would need to add those to the derivation before the build works.

I have added all the required dependencies in the derivation but the packages `devgoldyutils` and `mov-cli-test` are undefined
