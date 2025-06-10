From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typtea: init at 0.1.4
Date: Tue, 10 Jun 2025 10:50:49 +0000
Message-ID: <415542.c2958659856@nixpkgs.nixlore.dev>
In-Reply-To: <415542@nixpkgs.nixlore.dev>
References: <415542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415542#issuecomment-2958659856
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will probably have to eiher clean up the git history yourself or ask the person merging it to squash it into one commit

if you want to do it yourself you have to do an interactive rebase, but you merging develop into this branch might interfere with this.

Gernerally I would advise you to do `git rebase master` over `git merge master` since this makes the history a bit cleaner
