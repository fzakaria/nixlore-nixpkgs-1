From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invidious fails to load
Date: Wed, 21 Aug 2024 21:55:16 +0000
Message-ID: <336358.c2303075901@nixpkgs.nixlore.dev>
In-Reply-To: <336358@nixpkgs.nixlore.dev>
References: <336358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336358#issuecomment-2303075901
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, yes this is very likely due to youtube blocking invidious instances (see also https://github.com/iv-org/invidious/issues/4734 for a similar (or potentially the same) issue). currently, invidious master can be made to work with some configuration and when running `inv_sig_helper`, but there hasn't been a new upstream release yet with the changes.

@GaetanLepage what do you think? should we package the master branch again (and also `inv_sig_helper` to make it work)?
