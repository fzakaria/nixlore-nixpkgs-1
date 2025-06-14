From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Sat, 14 Jun 2025 07:35:47 +0000
Message-ID: <416356.c2972432593@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2972432593
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yazi does not follow semver, the version number only represents the release date

ah, TIL!

Well ... then we have to decide whether to backport nothing or everything. And if we opt for "nothing", we have to decide whether to revert changes that were made after the branchoff of the stable channel, right? 😆 

I would opt for "backport everything" because there's no reason for gatekeeping users for half a year.
