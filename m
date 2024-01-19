From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Fri, 19 Jan 2024 01:12:38 +0000
Message-ID: <278108.r1830920876@nixpkgs.nixlore.dev>
In-Reply-To: <278108@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#pullrequestreview-1830920876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this PR is paused and apologize for adding yet another review however -- i added a comment on how to get rid of the LD_LIBRARY_PATH and wrapper.

with those changes the program boots and looking at ldd output from on ubuntu the paths / libs look good. when exiting the program it coredumps tho that was happening with the wrapper too.
