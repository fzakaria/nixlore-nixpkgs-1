From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 12 Jul 2024 20:15:05 +0000
Message-ID: <326633.c2226293245@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2226293245
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the commit bit (though I've got a request in in the new thread, not sure which way that'll go).

Force-pushed to switch to LLVM git, dropping the backport. Let me know if the caching settings for hydra you mentioned are something that lives in nixpkgs code that I should add to this branch, or if it's more of a backend config thing that I should just hold on for.
