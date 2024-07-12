From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 12 Jul 2024 19:59:28 +0000
Message-ID: <326633.c2226274805@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2226274805
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the one hand, it seems like pinning emscripten to use llvmPackages_git could be an option if you think that that's going to actually be able to stay on track now that all this reworking has been done

I am okay with moving to the LLVM git but I think we'll have to change some caching stuff since it seems Hydra doesn't seem to build it. Another thing is that version is updated weekly so it should be understood that things could break easily. Luckily I have merge perms and I am the one who performs the update so as long as we do some extra testing, this shouldn't be a problem.
