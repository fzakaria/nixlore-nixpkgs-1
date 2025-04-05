From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] substituteAll: deprecate
Date: Sat, 05 Apr 2025 13:23:04 +0000
Message-ID: <395275.c2780722487@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275#issuecomment-2780722487
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's used, but not widely. Immediate deprecation sounds good, with removal [..] with the other one.
> 
> I don't believe that it's a useful thing to implement and is better implemented as a patch with multiple similar replacements.

Did that.

> I don't have a strong opinion other than that going off half-cocked is a bad idea.

OK, agreed. Will not deprecate it, yet.

> We're tracking the removal of the Nix function / build helper in #237216, not the Bash function, as I read it.

#237216 is about both the nix *and* the bash function, at least for me. I'm 100% set on removing the bash function, too, because it's even worse, at least for my efforts around `structuredAttrs`.

> Q1: Should we adjust the [docs](https://nixos.org/manual/nixpkgs/stable/#pkgs-substituteall) immediately? If yes, just add a deprecation or remove them already and point to ... (ah, we don't have `replaceVars` in the docs, yet?).

I now replaced the docs for `substituteAll` and `substituteAllFiles` with some basic docs for `replaceVars` (and `replaceVarsWith`).

Does that make sense at this stage?
