From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 2.2.1
Date: Tue, 10 Sep 2024 16:57:33 +0000
Message-ID: <340257.c2341488480@nixpkgs.nixlore.dev>
In-Reply-To: <340257@nixpkgs.nixlore.dev>
References: <340257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340257#issuecomment-2341488480
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is an issue preventing the build from happening, it affects my system and github CI. Apparently the submodule `QtScrcpyCore`, from the repo [barry-ran/QtScrcpyCore](https://github.com/barry-ran/QtScrcpyCore) cannot be cloned, giving this error
> 
> See #195117. The best option here would be manually copying that repo to store, since we don't have a lot of submodules. I'll try to fix `fetchgit`.
> 
> edit: [#195117 (comment)](https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-1410398050) would be fine.

Cool, the solution in the provided issue works perfectly. My question is just if this would be a temporary fix to keep until the issue has been resolved properly
