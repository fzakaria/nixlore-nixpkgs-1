From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensta: Add new package
Date: Fri, 22 Mar 2024 10:56:02 +0000
Message-ID: <298013.c2014836783@nixpkgs.nixlore.dev>
In-Reply-To: <298013@nixpkgs.nixlore.dev>
References: <298013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298013#issuecomment-2014836783
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's another, seemingly more popular [project called OpenSTA](https://en.wikipedia.org/wiki/OpenSTA),

Well, on second look I don't think it's more popular, and since it's Windows-only it won't get into nixpkgs. The only thing to consider is the chance that someone who wants the other OpenSTA will get confused if we name this derivation `opensta`, but I would say there's little chance of that, among other reasons because the other tool hasn't been updated in 15 years.
