From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 13:58:44 +0000
Message-ID: <411709.c2916465771@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916465771
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this <3

> the last one introduces a change of behavior: [...]

If I remember correctly when we initially introduced it we were afraid it was going to generate too much noise and wanted to first focus on stuff announcing themselves as cherry picks but changing all the content. I guess we can try a more aggressive approach and see what happen :)

> Maybe we want to adjust the message slightly to hint at how to cherry-pick correctly, instead?

Referencing https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests would be nice indeed.
