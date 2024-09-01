From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: adds maintainer, adds automatic updating
Date: Sun, 01 Sep 2024 14:23:41 +0000
Message-ID: <338768.c2323362785@nixpkgs.nixlore.dev>
In-Reply-To: <338768@nixpkgs.nixlore.dev>
References: <338768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338768#issuecomment-2323362785
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the issue referenced in the one you linked to was closed as fixed *before* the latest stable release. I’m wondering if there was just a communication issue here and upstream thought you were running a version other than the most recent stable one? 1.5 months isn’t very long since a release…

I worry a little about “automatic unattended upgrades are not recommended”, since that is exactly the situation many NixOS users will be in. Though if you’re testing the upgrades locally before landing them in Nixpkgs that’s mitigated to an extent.
