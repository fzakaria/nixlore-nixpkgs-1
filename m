From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Thu, 18 Sep 2025 07:10:43 +0000
Message-ID: <418955.c3305741002@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#issuecomment-3305741002
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when I wrote my comment, I went through a few of the app categories and briefly looked at a few apps. Most of them was adding some functionality where it's obvious that this can be done with pure PHP/JS and I don't expect to change that. I think we can categorize into "needs manual inspection" (e.g. recognize et al.), "can-be-upgraded-unattended" (the vast majority) and _maybe_ a "needs a check on larger upgrades" for stuff that _could_ introduce weird dependencies eventually.
