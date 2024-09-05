From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glamoroustoolkit: 1.0.11 -> 1.0.42
Date: Thu, 05 Sep 2024 15:31:59 +0000
Message-ID: <339709.c2332031721@nixpkgs.nixlore.dev>
In-Reply-To: <339709@nixpkgs.nixlore.dev>
References: <339709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339709#issuecomment-2332031721
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, the package was moved three months ago: [b69ed42](https://github.com/NixOS/nixpkgs/commit/b69ed4249d7ad2266043a7c16cf0b0cca7af08f6). I believe rebasing against the latest master will fix the problem.

I'm currently committing on top of:
```
commit 13c7cdc211e375ead8b14a78448b8512161e934e (origin/master, origin/HEAD)
Merge: 233f326a0056 09850cda27f7
Author: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>
Date:   Thu Sep 5 09:51:58 2024 +0530
```
so I don't think rebasing will help.  I'm a bit nervous trying to rebase as last time I did that it resulted in a mass ping. :-)

I'll see how your previous suggestion goes first.

Thanks!
