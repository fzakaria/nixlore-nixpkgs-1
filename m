From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.unstable: build from master, re-init at 2.22.0.pre20240321_6fd2f42c
Date: Wed, 24 Apr 2024 21:13:31 +0000
Message-ID: <305951.c2075855010@nixpkgs.nixlore.dev>
In-Reply-To: <305951@nixpkgs.nixlore.dev>
References: <305951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305951#issuecomment-2075855010
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `.git` & `.latest` now.

> I.e., something like meta.unstableOnly

Sounds good, but I don't think that this should be an ad-hoc addition here. This looks relevant for every -git variant of a package (e.g. zfs or llvm). For now, I'm inclined to just backport all attributes, including .git.
