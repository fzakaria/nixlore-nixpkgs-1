From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/haskell: unify pkg set update into single commit
Date: Mon, 07 Jul 2025 14:46:13 +0000
Message-ID: <423221.rc2190312883@nixpkgs.nixlore.dev>
In-Reply-To: <423221.rc2190280557@nixpkgs.nixlore.dev>
References: <423221@nixpkgs.nixlore.dev> <423221.rc2190280557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423221#discussion_r2190312883
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/merge-and-open-pr.sh b/maintainers/scripts/haskell/merge-and-open-pr.sh

Seems like a good idea, though I'm not sure that it is really worth the CI time and hassle maintaining the workflow given that only very few PR touch the relevant files.
