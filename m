From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 18:54:09 +0000
Message-ID: <318740.r2108544388@nixpkgs.nixlore.dev>
In-Reply-To: <318740@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#pullrequestreview-2108544388
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Blocking now due to lack of testing.

(there are far too many instances of `foo.bar` where it should've been `"foo.bar"` and given that said option does `attrsOf (oneOf [str int])`, this shouldn't even evaluate.
