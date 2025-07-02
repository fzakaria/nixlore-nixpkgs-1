From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.*: replace version checks
Date: Wed, 02 Jul 2025 19:36:37 +0000
Message-ID: <421842.c3029099918@nixpkgs.nixlore.dev>
In-Reply-To: <421842@nixpkgs.nixlore.dev>
References: <421842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421842#issuecomment-3029099918
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Contributors need to remember to run the tests manually...

Maybe a alternative hook?

If we want we could run both tests via postInstallCheck right?

> Again, sorry for breaking your PRs...

No worries.

> I would still prefer if you set `dontVersionCheck = true;` on any packages that might fail in your open PRs and defined a version check like this as an exception, not the rule.

For current nutshellPluigins yes, for other existing nutshell pluigins maybe and for nixpkgs as a whole `-unstable` is used relatively often and when I remember correctly even standardized.
But If others also think that the tests should not be changed I will do that, sure.

> But I defer to other reviewers, because the [ikea effect](https://en.wikipedia.org/wiki/IKEA_effect) might be at play here 😅 

I would also really like to hear others options.

I could also imagine adding a allowUnstableSuffix option to versionCheckHook would be a option.
