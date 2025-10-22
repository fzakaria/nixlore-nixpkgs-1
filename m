From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 22:49:56 +0000
Message-ID: <271762.rc2453521443@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2452182846@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2452182846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453521443
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

Hm, good point. I hadn't considered this from the 25.11 release window perspective.

I guess while it is a breaking change from a release-note perspective, it's also backwards compatible due to the compatibility layer... So maybe we can have our cake and eat it here; I'm not sure we need to consider this a breaking change from the release's perspective or make it a release blocker, but I'll defer to someone more knowledgeable on that.
