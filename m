From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Tue, 19 Dec 2023 13:50:38 +0000
Message-ID: <273220.c1862795078@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1862795078
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It removes a bunch of maintainers, that don't seem to have a github account and don't appear to be active anymore
> 
> I guess it's hard to determine whether somebody is still active when we have no associated github account though. That sounds like another good reason for making it mandatory.

Experience shows that checking for activity (the docs say 3 months) isn't reliably done before removing maintainers.

If we want to do it, accounts with Discourse linked (see https://github.com/NixOS/nixpkgs/pull/275059) could work equally well.
