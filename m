From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions: clean up old libxml compat patches
Date: Sun, 29 Sep 2024 09:30:38 +0000
Message-ID: <345241.c2381282644@nixpkgs.nixlore.dev>
In-Reply-To: <345241@nixpkgs.nixlore.dev>
References: <345241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345241#issuecomment-2381282644
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this should be moved to `php-src-nix` then. For us, it's effectively dead code.

Also, I don't think this is a good precedent: if we want to carry out larger changes in the code, it's kinda hard to test whether we don't break this by accident since this isn't used by us. If something more substantial such as dependencies change, do we also keep the old dependencies and everything?
