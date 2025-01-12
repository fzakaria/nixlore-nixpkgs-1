From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: fix datalad issue
Date: Sun, 12 Jan 2025 12:01:01 +0000
Message-ID: <372997.c2585704969@nixpkgs.nixlore.dev>
In-Reply-To: <372997@nixpkgs.nixlore.dev>
References: <372997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372997#issuecomment-2585704969
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By adding the backport label in #357153, I was able to create #373163. Once that's merged, we can do the same to #365286.

That's easier than manually backporting. If you do, then you need to follow the contribution guidelines about backporting, you can find here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
