From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Wed, 26 Jun 2024 08:39:04 +0000
Message-ID: <322600.c2191139561@nixpkgs.nixlore.dev>
In-Reply-To: <322600@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#issuecomment-2191139561
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant, @omar-polo, @wahjava This is my take on the got hard-coded paths issue folks have been discussing in #297154 and more recently in #322202 (what a great PR 👏).

From the arguments I've heard it seems to me that the "most flexible" approach for NixOS, i.e. patching the source to `execvp`, is "fighting" the upstream source too much and likely brittle and tedious to maintain with changes from upstream.

Even though folks may disagree with the design or choices made upstream I don't think it is up to this project to "fix" that.

Hence this proposal to use the upstream source and its configuration/customization capabilities as is.

What are peoples thoughts on this?
