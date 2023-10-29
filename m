From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Sun, 29 Oct 2023 19:35:55 +0000
Message-ID: <264084.c1784205612@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784205612
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently none, but as you alluded, future updates of electron on nixpkgs might introduce more breakages

I'm not sure I can agree with that rationale. A pinned version of electron is *guaranteed* to introduce breakages if it isn't updated. The pin to 27 could also easily break if 27 were marked insecure or removed from nixpkgs. Without automated pinning it doesn't seem worth it unless, per @kirillrdy's proposal, there were an automated test to verify that the pin has some value.
