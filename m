From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:53:19 +0000
Message-ID: <419878.rc2166779594@nixpkgs.nixlore.dev>
In-Reply-To: <419878.patch.2fa1151e5444@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.patch.2fa1151e5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166779594
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -30,7 +30,7 @@ concurrency:
>  # Labels will most likely not exist in forks, yet. For this case,
>  # we add the issues permission only here.

This comment should also be removed/updated
