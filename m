From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: Fix textual version
Date: Mon, 30 Sep 2024 23:11:02 +0000
Message-ID: <345228.c2384349243@nixpkgs.nixlore.dev>
In-Reply-To: <345228@nixpkgs.nixlore.dev>
References: <345228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345228#issuecomment-2384349243
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like dooit is broken on master now from a textual update https://github.com/NixOS/nixpkgs/pull/344813. This fixes it not even running, too. Discovered incidentally in https://github.com/NixOS/nixpkgs/pull/345234#issuecomment-2384060551 but locking textual fixes the error we're seeing. Seems the ryantm auto updates must only run the version check on the package being updated but doesn't run the tests on the dependencies that get rebuilt.
