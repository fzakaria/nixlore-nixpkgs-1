From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 5.20 -> 5.21.0
Date: Tue, 19 Mar 2024 15:12:33 +0000
Message-ID: <296439.c2007457467@nixpkgs.nixlore.dev>
In-Reply-To: <296439@nixpkgs.nixlore.dev>
References: <296439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296439#issuecomment-2007457467
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version is an LTS. If we're planning to keep lxd in tree, I'd suggest we stick with LTS moving forward.

Note that this is currently failing the lxd-to-incus test, since 5.21 is not currently supported for migrations. Users who make this upgrade will currently not be able to migrate to incus if they so choose. Incus may add this as a supported migration, at the cost of an `auth` table.
