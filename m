From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] Backport broadcom_sta: add patch to compile on kernel 6.13
Date: Sat, 08 Feb 2025 21:02:51 +0000
Message-ID: <378349.c2645940416@nixpkgs.nixlore.dev>
In-Reply-To: <378349@nixpkgs.nixlore.dev>
References: <378349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378349#issuecomment-2645940416
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do backports with `git cherry-pick -x` to make the "check cherry-pick" CI job work.

More details: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
