From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix hardcoded modules path
Date: Fri, 09 Feb 2024 19:37:29 +0000
Message-ID: <286985.c1936496982@nixpkgs.nixlore.dev>
In-Reply-To: <286985@nixpkgs.nixlore.dev>
References: <286985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286985#issuecomment-1936496982
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read revert as doing a revert independent of other changes. Reverting this as part of a PR reopening https://github.com/NixOS/nixpkgs/pull/286330 is of course necessary. Yes I agree explicit patches > substitute in general.
