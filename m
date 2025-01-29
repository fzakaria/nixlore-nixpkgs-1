From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: 25.1.5 -> 25.1.6
Date: Wed, 29 Jan 2025 06:40:53 +0000
Message-ID: <377623.r2580137041@nixpkgs.nixlore.dev>
In-Reply-To: <377623@nixpkgs.nixlore.dev>
References: <377623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377623#pullrequestreview-2580137041
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are several changes in here:

* Version update
* Rewriting to use the `finalAttrs` pattern instead of a `let ... in`
* Change of the `meta` attribute to not use the `with lib;` pattern
* Adding of the update script

Please split your commit into several commits, each doing one change at a time.
Normally I wouldn't mind a bit of change next to a version update, but this is simply too much, sorry.

Either way, thanks in advance for your effort!
