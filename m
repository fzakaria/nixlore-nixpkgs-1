From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobuilder: 3.0 -> 3.1
Date: Thu, 24 Oct 2024 11:24:44 +0000
Message-ID: <350825.c2435010940@nixpkgs.nixlore.dev>
In-Reply-To: <350825@nixpkgs.nixlore.dev>
References: <350825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350825#issuecomment-2435010940
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jnsgruk The failure in building the test is in fact important and should not have been ignored. In this case the lxc systemd generator, which is a patch set to customize it for nixos, failed to imply. This likely means lxc images are now broken.
