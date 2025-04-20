From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix stage1 gettext build (with gcc14)
Date: Sun, 20 Apr 2025 15:54:55 +0000
Message-ID: <399694.c2817231842@nixpkgs.nixlore.dev>
In-Reply-To: <399694@nixpkgs.nixlore.dev>
References: <399694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399694#issuecomment-2817231842
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I don't really see how that flag could help.

It makes incompatible pointer not an error, so the status quo remain the same with what we have with gcc13 in bootstrap tarball now. We don't fix it, but it won't be in the way of bootstrap, which is kinda... helpful.

Anyway, do we still allow some non-obvious fixes to rebuild the world after feature freeze?
