From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fum: 0.6.4 -> 0.9.17
Date: Sat, 01 Feb 2025 22:21:00 +0000
Message-ID: <378096.c2629140140@nixpkgs.nixlore.dev>
In-Reply-To: <378096@nixpkgs.nixlore.dev>
References: <378096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378096#issuecomment-2629140140
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Diff LGTM, but please split refactors and updates into separate commits
> 
> it's only a small "refactor". I didn't know that something so tiny had to be separated into commits.

I think it's just good practice to split different kinds of changes into different commits. Of course, for very small changes it's not *that* critical, but in general it makes it easier both to review a PR and to revert only parts of a PR later, in case that's necessary for whatever reason. In this case specifically I think that adding an `updateScript` and a changelog is different enough from a simple version bump, so splitting this into two commits would make sense to me...
