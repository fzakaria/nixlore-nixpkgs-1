From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Mon, 11 Mar 2024 12:33:24 +0000
Message-ID: <294754.r1927697535@nixpkgs.nixlore.dev>
In-Reply-To: <294754@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#pullrequestreview-1927697535
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The test file cannot be accessed currently, it will need to be added to `nixos/tests/incus/default.nix` similar to the other tests.

Please make sure you're testing the changes locally. This change does not currently eval.

It would be best if you could rebase and squash all these commits, including the fix below, into a single commit.
