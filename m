From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/haskell: unify pkg set update into single commit
Date: Mon, 07 Jul 2025 14:31:53 +0000
Message-ID: <423221.rc2190280557@nixpkgs.nixlore.dev>
In-Reply-To: <423221.patch.b6e8057a4d18@nixpkgs.nixlore.dev>
References: <423221@nixpkgs.nixlore.dev> <423221.patch.b6e8057a4d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423221#discussion_r2190280557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/merge-and-open-pr.sh b/maintainers/scripts/haskell/merge-and-open-pr.sh

> Ideally, running regenerate-hackage-packages.sh is a no-op for every Nixpkgs revision.

Yes!

I was thinking about running this script in CI on changes to any of the configuration or hackage-packages directly. If there's a diff, the job fails. This would give immediate, blocking, feedback to those who modify hackage-packages directly.

WDYT?
