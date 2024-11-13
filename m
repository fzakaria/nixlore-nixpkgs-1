From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Wed, 13 Nov 2024 02:23:45 +0000
Message-ID: <339370.c2472221657@nixpkgs.nixlore.dev>
In-Reply-To: <339370@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#issuecomment-2472221657
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it should be another commit? but isnt that also against contribution guidelines

The action of formatting the file is one logical step and should therefore be one commit separated from all the other logical steps/commits.

I don't see how that violates any contributing guidelines, it tells you to do exactly that.

> and if it needs to be another commit, whats the naming convention? sorry for so many questions, i just read the guidelines and it just mentions
> 
> ```
> (pkg-name): (from -> to | init at version | refactor | etc)
> 
> (Motivation for change. Link to release notes. Additional information.)
> ```

I'm not sure what you're confused about, it tells you right there. You're touching BSMM and what you're doing is apply nixfmt or IOW formatting the nix expressions. Following the pattern given that leaves us with: `beatsabermodmanager: format using nixfmt`. Stating a motivation isn't required here as it should be obvious.

If the way this section of the contributor's manual is written wasn't immediately understandable to you, please open an issue about that. Most of us don't frequently have a need to read and understand the contributor's manual and will therefore not be aware of any shortcomings.   
Alternatively, you could even open a PR where you change the wording such that you would have understood it better. The contributor's manual isn't set in stone and any change to it that helps onboarding future contributors is welcome.

It's absolutely fine and even encouraged to ask questions if you're unsure about something but please always be specific in your questions so that we can effectively answer them.
