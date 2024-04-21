From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 21 Apr 2024 20:57:19 +0000
Message-ID: <271071.r2013516260@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#pullrequestreview-2013516260
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you clean up the commits a little? You're adding inference in one and removing it later for instance which is a bit confusing.

For future reference, the treewide commit should also have a commit message describing the background for the change. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages

Otherwise, the diff LGTM apart from this nit.

This sort of patch can only really be tested properly by rolling it out to users, so let's do that.
