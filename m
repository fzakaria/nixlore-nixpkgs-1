From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: add per-instance lxcfs and disk hot-resize
Date: Thu, 19 Sep 2024 15:20:56 +0000
Message-ID: <340542.c2361326587@nixpkgs.nixlore.dev>
In-Reply-To: <340542@nixpkgs.nixlore.dev>
References: <340542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340542#issuecomment-2361326587
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incus-lts v6.0.2 backported both these features, so should be handled. May need to expose the lts boolean from the package so we can logically handle this.
