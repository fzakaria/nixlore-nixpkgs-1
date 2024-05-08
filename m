From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 08 May 2024 19:49:23 +0000
Message-ID: <310088.c2101313483@nixpkgs.nixlore.dev>
In-Reply-To: <310088@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#issuecomment-2101313483
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this for allowing unprivileged users to run containers, or for allowing containers themselves to be unprivileged?

Would you be willing to write a nixos test for lxc to verify that this provides the desired behavior?
