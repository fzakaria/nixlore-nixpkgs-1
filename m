From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: use patched editline
Date: Wed, 11 Sep 2024 07:59:19 +0000
Message-ID: <341131.c2342929147@nixpkgs.nixlore.dev>
In-Reply-To: <341131@nixpkgs.nixlore.dev>
References: <341131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341131#issuecomment-2342929147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO there should be a high bar to having custom patched versions of dependencies for single programs, and I'm not sure this really meets it.  If this patch is really suitable for upstream, why make a new, Lix-only editline package rather than applying it to the normal editline?  But even then, given it was only sent upstream a couple of days ago, why not wait and see what happens upstream?  What's the hurry?  (If we apply it before it's upstream there's a risk we end up diverged from upstream forever, which is not a good situation to be in, especially by accident.  If we wait and see, there's a good chance we can avoid having to worry about that situation.)
