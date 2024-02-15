From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus.ui: init at 0.5
Date: Thu, 15 Feb 2024 12:53:27 +0000
Message-ID: <286614.r1882694117@nixpkgs.nixlore.dev>
In-Reply-To: <286614@nixpkgs.nixlore.dev>
References: <286614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286614#pullrequestreview-1882694117
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've built this on x86 and aarch64, but otherwise haven't tested it.

If we do deprecate LXD this will need to change, but it's fine to just override the lxd ui package for now.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
