From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch module: fixing missing ovschema path for db upgrade
Date: Sat, 25 Jan 2025 19:03:02 +0000
Message-ID: <376751.c2614067633@nixpkgs.nixlore.dev>
In-Reply-To: <376751@nixpkgs.nixlore.dev>
References: <376751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376751#issuecomment-2614067633
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're expecting the ovn package to be a drop-in replacement for openvswitch, then yeah we should focus the efforts there for any issues. And we should add a nixos test that validates that drop-in.
