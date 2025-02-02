From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Sun, 02 Feb 2025 10:35:10 +0000
Message-ID: <332780.c2629337621@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2629337621
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Unfortunately I don't think we can automate the testing for this a lot, since every app is different. Installing and enabling an app doesn't guarantee that it will actually work in the end.

Yeah, I don't think that's realistic either (and isn't nowadays already).
But this is essentially what I'd like to get more opinions on (though it boils down to whether we want to keep things as-is[1] or whether to package more and more stuff).

So for me the core question is whether we want to check apps for external dependencies that keep us from packaging[2].

[1] even though the testing story isn't that great already, I'd argue.
[2] and now that I'm thinking of it, we'll probably have to work in batches: there are 600 apps out there (assuming the number of merged PRs in the repo corresponds to the number of apps)
