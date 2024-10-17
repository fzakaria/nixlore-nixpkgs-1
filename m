From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.1 -> 0.6.2
Date: Thu, 17 Oct 2024 16:07:52 +0000
Message-ID: <349023.c2419953859@nixpkgs.nixlore.dev>
In-Reply-To: <349023@nixpkgs.nixlore.dev>
References: <349023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349023#issuecomment-2419953859
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All tests passed. I've noticed that some of the tests print [Fontconfig errors]
> 
> That's not new with this commit, and doesn't seem to cause the tests to fail, but maybe it's interesting.

I believe I spotted some fontconfig errors while working on the 0.6.1 bump. Can't recall if they were exclusive to tests or also present at runtime...

At the time we had bigger things to worry about, so I let it slip my mind... I haven't noticed any visual issues with font rendering at runtime, but I also have nothing to compare it to.

I think we can just monitor the situation for now and see if any issues crop up?
