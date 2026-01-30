From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: build from source
Date: Fri, 30 Jan 2026 15:12:09 +0000
Message-ID: <360270.c3824249040@nixpkgs.nixlore.dev>
In-Reply-To: <360270@nixpkgs.nixlore.dev>
References: <360270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360270#issuecomment-3824249040
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the delayed response (i was at a conference/traveling).

I also took the time to inquire about the reasoning & to communicate the case in regards of nixpkgs,
sadly submitting the comment errored out, since upstream removed the parent-issue (which was the official inquiry by the homebrew maintainers).
As you can see in the other referenced homebrew discussion, all other statements/comments were removed by upstream too.

I assumed that might have been the heat of the moment, and planned on confirming this with upstream at the beginning of January,
this is when i was greeted with this mail:

https://github.com/user-attachments/assets/53ac91dc-3112-4176-a662-786c442e2034

As a result and considering the timeline of the events, I concluded that there might be a deeper cause than "failed damage control".
Thus, personally, I decided not to invest more of my free-time on this project & started the migration to another stack.

@Malix-Labs :
Regarding your question:
I do not think that it is unfixable. As a result of this PR & some debugging sessions i concluded that the correct approach would be to improve the upstream build-chain (pom.xml) & to mainline it (or worst case, apply them in the patchphase).
You might also want to look into the packaging of eclipse in nixpkgs.
