From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 12 Jul 2024 20:18:06 +0000
Message-ID: <326633.c2226296569@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2226296569
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have the commit bit (though I've got a request in in the new thread, not sure which way that'll go).

Well, that's always alright. Could just PR into a PR when necessary until you have access.

> Force-pushed to switch to LLVM git, dropping the backport.

Sweet, I was running a nixpkgs-review and everything was rebuilding lol. Let's see what this is like now.

> Let me know if the caching settings for hydra you mentioned are something that lives in nixpkgs code that I should add to this branch, or if it's more of a backend config thing that I should just hold on for.

Yeah, I'll look myself and ask around if I can't figure out where it's at.
