From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add home_mount_prefix to BindPaths if set
Date: Tue, 18 Feb 2025 14:06:52 +0000
Message-ID: <382915.c2665820241@nixpkgs.nixlore.dev>
In-Reply-To: <382915@nixpkgs.nixlore.dev>
References: <382915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382915#issuecomment-2665820241
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, it looks like the issue is kanidm is failing to create the home directory. Makes sense that this is needed.
