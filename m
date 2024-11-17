From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of reliable feedback channel for PRs
Date: Sun, 17 Nov 2024 13:25:26 +0000
Message-ID: <356607.c2481266178@nixpkgs.nixlore.dev>
In-Reply-To: <356607@nixpkgs.nixlore.dev>
References: <356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356607#issuecomment-2481266178
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that @zeuner's maintainer is missing the github and githubId fields. So ofborg and other tools are unable to make the association and tag him.

That's what these fields are for @zeuner.

The last time somebody tried to fix that association, zeuner threatened to sue the NixOS Foundation over GDPR violation. It might have been a heat of the argument type of thing, but please be careful before posting any links and let zeuner decide what they want to do.
