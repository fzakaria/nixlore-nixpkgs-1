From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Tue, 31 Oct 2023 21:44:59 +0000
Message-ID: <264241.c1788080149@nixpkgs.nixlore.dev>
In-Reply-To: <264241@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#issuecomment-1788080149
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. Not necessarily at least. You could ask someone with an ARM mac to verify that the package works correctly if you suspect it won't, but I think this is ready for merge despite the queued test. You'll just have to wait for someone with commit rights to have a look at it.

I'm not sure how familiar you are with the process of getting things merged in nixpkgs, considering this is your first PR. It can be a bit of a slow process, because we have so many PRs compared to the number of reviewers and committers. There are ways you can try to ask for more reviews, namely through the "PRs ready for *" threads on discourse, or in our matrix dev channels.

Alternatively, if you feel like you're up to the challenge, we would be really happy to have some more reviewers. There are several ways to help out with this that doesn't require deep internal knowledge of nix, NixOS or nixpkgs. Something like just building and testing out the software (using tools like [nixpkgs-review](https://github.com/Mic92/nixpkgs-review)) in the different PRs would be a great help. This would speed up the process for everyone.
