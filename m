From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Wed, 11 Sep 2024 22:12:22 +0000
Message-ID: <334674.c2344792130@nixpkgs.nixlore.dev>
In-Reply-To: <334674@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#issuecomment-2344792130
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resolved the review comments - but I can't get it building like this somehow the tests on "protonvpn-gui" will be executed despite `doCheck` is false or do I miss something?

Maybe someone can help out here :)

Is there a way to keep these as separate commit as splitting it up to the 15 commits with new files is quite a mess and does not even work well with `git stash`?
