From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: make notmuch optional
Date: Tue, 04 Mar 2025 21:51:51 +0000
Message-ID: <387060.c2699021636@nixpkgs.nixlore.dev>
In-Reply-To: <387060@nixpkgs.nixlore.dev>
References: <387060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387060#issuecomment-2699021636
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I take my inspiration from #386733 , but the goal was more to make it possible to disable notmuch support, but since it was there I didn't want to break people expectation and see people open issue because notmuch is broken on their setup because I disable it by default.
