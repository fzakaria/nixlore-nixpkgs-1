From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: fix hint allowNonSourcePredicate for python packages
Date: Wed, 27 Dec 2023 01:46:51 +0000
Message-ID: <273449.c1869869674@nixpkgs.nixlore.dev>
In-Reply-To: <273449@nixpkgs.nixlore.dev>
References: <273449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273449#issuecomment-1869869674
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. but then again this is only the text suggesting an addition for the user to make to their config. Ultimately they're free to write whatever predicate function they like. We're not actually "breaking" anything of theirs.
