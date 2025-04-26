From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport: `release-24.11`] nano: 8.2 -> 8.4
Date: Sat, 26 Apr 2025 16:53:21 +0000
Message-ID: <396908.c2832431793@nixpkgs.nixlore.dev>
In-Reply-To: <396908@nixpkgs.nixlore.dev>
References: <396908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396908#issuecomment-2832431793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `git cherry-pick -x` in the future for backporting, to make the CI job that checks cherry-picks work. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes for details.
