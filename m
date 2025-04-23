From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Wed, 23 Apr 2025 17:09:25 +0000
Message-ID: <400816.c2824980306@nixpkgs.nixlore.dev>
In-Reply-To: <400816@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#issuecomment-2824980306
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I tried to keep everything the same. redirects.json came about after my changes to refactor the derivation(s) so I don't know why they use index.html.

I do buy this change. I note that [the production site](https://nixos.org/manual/nixpkgs/unstable/index.html) `manual.html` is nowhere to be seen and `index.html` rules the day.

@fricklerhandwerk / @NixOS/documentation-team do you all have any idea about how this derivation makes it way to that site?
