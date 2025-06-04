From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcc: Disable broken-on-darwin man pages output
Date: Wed, 04 Jun 2025 08:49:41 +0000
Message-ID: <413537.c2939175862@nixpkgs.nixlore.dev>
In-Reply-To: <413537@nixpkgs.nixlore.dev>
References: <413537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413537#issuecomment-2939175862
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dgramop. I'm happy to respond. (Not a darwin user, but interested in sdcc.)

> This is due to a change in sigrok's makefiles.

I guess you mean `sdcc` here? (I don't think sdcc depends on sigrok.)

Some things I'd like to see changed before merging:

* Nixpkgs commit messages should start with package name, so `sdcc: disable broken-on-darwin man pages output`. And in the commit message body, please use full sentences; start with capital letter, end with period.
* Is there an upstream issue about this? If not, can you create one?
* In the code where the "man" output is disabled, please add a comment explaining why that change is there / link to upstream issue. That way we'll hopefully remember to remove the workaround later.
