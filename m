From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Mon, 11 Mar 2024 23:54:13 +0000
Message-ID: <294383.c1989659856@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#issuecomment-1989659856
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Voicing my opinion as a with-hater, I am against merging this pull request.
The merits of getting rid of `with` are mostly technical, not stylistic.

If the technical merits of banishing `with` to the most limited scopes (namely, a single line) don't convince everyone, then it is not good to force it over everyone - and way worse is to force it as a _style_.
