From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes break emacs-macport build
Date: Fri, 02 Aug 2024 17:04:04 +0000
Message-ID: <331583.c2265807648@nixpkgs.nixlore.dev>
In-Reply-To: <331583@nixpkgs.nixlore.dev>
References: <331583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331583#issuecomment-2265807648
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. the commit mentioned in that failing build represents a merge of 694 commits. There are a lot of changes to the `darwin.stdenv` in that set.

My bisect is going slowly enough that I doubt it will finish before my upcoming vacation, so I may not have anything more precise for you until mid-August. Until then, I'll just freeze my personal nixpkgs at `038fb464fcfa79b4f08131b07f2d8c9a6bcc4160`.
