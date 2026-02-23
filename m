From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Mon, 23 Feb 2026 23:52:08 +0000
Message-ID: <379864.c3948009043@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3948009043
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@con-f-use I'm sorry for the double work here, I didn't notice the duplicated PR until after finishing improvements on mine. I'll leave it to you to decide which one to keep, I'm happy either way.

I had to rebase to fix the commit message, but the final commit has the improvements we discussed: read only shell helper and path replacements.
I ended up using bash substitution to skip replacing strings in comments, but that is the same logic used by `substituteInPlace`. Is that ok?
