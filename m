From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Fri, 08 Nov 2024 08:28:41 +0000
Message-ID: <341598.c2464113233@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2464113233
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I keep fixing merge issues and pushing them? Due to the force push, the commit ids will change and I am not sure if this would change the 'state' of the approval

It's usually a release notes that gets conflicts. The easy fix is to add your entry somewhere in the middle, this should reduce the probability of conflicts. 24.11 could be released before this pull request is merged and release note will have to be moved to the new release-notes file.
Don't worry about force push, but I suggest you make this pull request a draft before doing so since there could be issues e.g. it's possible to rebase onto a wrong branch and your pull request will ping a lot of people. Converting your pull request to draft first will prevent this.
