From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/buildNpmPackage: Hoist npmHooks into higher scope
Date: Thu, 28 Dec 2023 14:02:46 +0000
Message-ID: <277329.r1798121408@nixpkgs.nixlore.dev>
In-Reply-To: <277329@nixpkgs.nixlore.dev>
References: <277329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277329#pullrequestreview-1798121408
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR!

Could you help explain some of the motivation for this change?

It makes it so you can't necessarily override nodejs version in the `buildNpmPackage` call anymore since the `nodeSrc` and the `nodeGyp` no longer would match the nodejs version in inputs (and there have been changes before that break that sort of build, e.g. between 16 and 18 iirc)
