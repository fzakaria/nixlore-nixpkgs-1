From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 16:14:51 +0000
Message-ID: <292993.c1987282612@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1987282612
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To make this work, we will have to split the commit into two commits

Hmm, there's really no other way to trick git into detecting the change otherwise? :/ 

I mean, we're trading the ability to bisect postgresql here.
That said, I think it should be possible to fix the issue with the other rename by `callPackage`ing `postgresql/generic.nix` in the first commit, right?
