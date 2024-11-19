From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: use new cargo fetcher part 5
Date: Tue, 19 Nov 2024 13:23:41 +0000
Message-ID: <357266.r2445470102@nixpkgs.nixlore.dev>
In-Reply-To: <357266@nixpkgs.nixlore.dev>
References: <357266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357266#pullrequestreview-2445470102
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The problems from https://github.com/NixOS/nixpkgs/pull/356862 remain:

* Treewide formatting changes mixed into commits that affect the build.

* No independent review of the scripts and confirmation of reproduction as of yet.

Leaving this as an indicator not to merge until they have been addressed.
