From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] popping-dikr: init at 1.1.2
Date: Fri, 19 Jul 2024 04:17:25 +0000
Message-ID: <327904.c2238083509@nixpkgs.nixlore.dev>
In-Reply-To: <327904@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904#issuecomment-2238083509
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Base on [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) requirement, you should use git rebase to squash the different commit on a same topic into one, and forced push it back to your repos.
> 
> And your **commit message** and the **title** of this PR should be `popping-dikr: init at 1.1.2`

 Looks like you haven't done this yet.
nixpkgs have it's requirement of commit message.

e.g.
it should be something like `maintainers: add IbrahimOuhamou` and `popping-dikr: init at 1.1.2`
(squash other commit into popping-dikr: init at ... commit)
