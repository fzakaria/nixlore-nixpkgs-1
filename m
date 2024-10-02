From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Wed, 02 Oct 2024 12:29:31 +0000
Message-ID: <345899.c2388522772@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-2388522772
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't run ofborg on these yet, because they won't succeed but incus can be tested by building `incus-lts.passthru.tests.container-systemd-init` and `incus-lts.passthru.tests.container-legacy-init`
