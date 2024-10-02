From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Wed, 02 Oct 2024 12:27:56 +0000
Message-ID: <345899.r2342777418@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#pullrequestreview-2342777418
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks @aanderse for the ping. This is indeed a breaking change for incus (and probably lxc) containers.

Perhaps now is a good time to remove some of the overload on `isContainer`? Maybe this PR could instead introduce an option specifically for nspawn, and condition based on that?
