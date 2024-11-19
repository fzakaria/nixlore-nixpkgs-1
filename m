From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: use new cargo fetcher part 4
Date: Tue, 19 Nov 2024 13:23:34 +0000
Message-ID: <357265.r2445469813@nixpkgs.nixlore.dev>
In-Reply-To: <357265@nixpkgs.nixlore.dev>
References: <357265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357265#pullrequestreview-2445469813
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The problems from https://github.com/NixOS/nixpkgs/pull/356862 remain:

* Treewide formatting changes mixed into commits that affect the build.

* No independent review of the scripts and confirmation of reproduction as of yet.

Leaving this as an indicator not to merge until they have been addressed.
