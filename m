From: "colons" <colons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: defaults to google search engine
Date: Tue, 05 Nov 2024 12:37:02 +0000
Message-ID: <344417.c2457058920@nixpkgs.nixlore.dev>
In-Reply-To: <344417@nixpkgs.nixlore.dev>
References: <344417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344417#issuecomment-2457058920
X-GitHub-Login: colons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is concerning to me. not only is google the default search engine, but ~~it has autocomplete enabledm too~~ (edit: this is not (currently?) true). much of the value of librewolf is its default configuration; if that's not being applied, what else might be missing?

the problem isn't `wrapFirefox` as far as i can tell; this still happens with `librewolf-unwrapped`
