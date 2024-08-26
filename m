From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Silent retirement of maintainers
Date: Mon, 26 Aug 2024 18:50:13 +0000
Message-ID: <290642.c2310852041@nixpkgs.nixlore.dev>
In-Reply-To: <290642@nixpkgs.nixlore.dev>
References: <290642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290642#issuecomment-2310852041
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still interested in an RFC that also removes inactive maintainers. It helps to decided what packages are unmaintained and which can ultimately removed from nixpkgs.
Of course the person that is inactive should be informed with a reasonable time to respond.
The reason is that more package means more work for others i.e. when doing refactoring or bumping dependencies.
In nixpkgs we make it easy to add packages, therefore it shouldn't be harder to remove packages. Nixpkgs should not just be a dumping ground, if people don't have time to maintain their stuff, we rather not should have these packages.
When it comes to pinging former maintainers, there is also a "blame" and "log" view for every package that can be used even if no current maintainer is assigned. Github often suggest candidates to ping or review when making a pull request.
