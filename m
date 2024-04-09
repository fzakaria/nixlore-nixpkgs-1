From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Tue, 09 Apr 2024 09:34:31 +0000
Message-ID: <284010.c2044565858@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2044565858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've locked the conversation to stop the general off topic chat in this PR as every comment pings 20 plus people.

> It normally takes roughly ~3 days unfortunately, and that's an optimistic estimate.

It really depends on the changes that are going through and if there are regressions it takes a bit longer but we are generally really fast in the last months.

> I really do wish something can be done about it, it would be disastrous the next time something like xz actually hits NixOS.

xz is a totally separate issue as this is part of the bootstrapping and updating those packages takes way longer because, well it is the bootstrapping.
