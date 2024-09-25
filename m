From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: emphasize trade-off between versionCheckHook and testers.testVersion
Date: Wed, 25 Sep 2024 16:42:21 +0000
Message-ID: <344321.r2328845235@nixpkgs.nixlore.dev>
In-Reply-To: <344321@nixpkgs.nixlore.dev>
References: <344321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344321#pullrequestreview-2328845235
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in contrast to this blocking/non-blocking dilemma, the cases where `--replace-fail` fits is much more common then `--replace-warn` but still, IIRC I've seen `--replace-quiet` legitimate usages.
