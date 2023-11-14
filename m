From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator-rs: init at 0.7.6
Date: Tue, 14 Nov 2023 06:33:56 +0000
Message-ID: <267371.r1728996264@nixpkgs.nixlore.dev>
In-Reply-To: <267371@nixpkgs.nixlore.dev>
References: <267371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267371#pullrequestreview-1728996264
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi!

Awesome, thanks for contributing this package!

There are a few things that IMO have to be changed: First of all, the patch file introduces more changes than necessary. Keep the changed stuff from patches as minimal as possible. For example, removing the "RS" prefix - that's renaming the application from what the original authors wanted it to be named. We shouldn't do that.

Also, we might want to see whether we can contribute these changes upstream - what do you think? The changes to the `Makefile` could be contributed upstream I guess... maybe they'll be accepted?

From the nix code itself, this PR looks fine IMO! :tada: Thanks again for taking the time for contributing!
