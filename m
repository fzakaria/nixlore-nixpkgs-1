From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 29 Mar 2024 04:23:08 +0000
Message-ID: <294347.c2026624914@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2026624914
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the best hypothesis you will need to do this anyway, since the history is too messy to be accepted right now.

huh? yeah i know i'll need to squash before merge (unless a commiter wants to just do a non-rebase merge, which wouldn't be a huge loss considering my commits aren't signed anyways), but that's different from rewriting the actual documentation i added to the manual.

> I am suggesting something else entirely here

i understand your suggestion, but i'm unsure what it is supposed to do other than probably make this PR encounter a merge conflict in the future.

> one commit with the bare minimal: the code that merely implements the field, without the fuss about the fallback heuristics 

this will be 4 trivial lines of code, essentially the equivalent to adding an undocumented field to a struct and nothing else.

i fail to see how this is an improvement over the current situation.
