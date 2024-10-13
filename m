From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team-list: establish the Darwin team
Date: Sun, 13 Oct 2024 02:43:17 +0000
Message-ID: <348183.rc1797961420@nixpkgs.nixlore.dev>
In-Reply-To: <348183.rc1797958871@nixpkgs.nixlore.dev>
References: <348183@nixpkgs.nixlore.dev> <348183.rc1797958871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348183#discussion_r1797961420
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -21,6 +21,14 @@
>          - pkgs/by-name/ne/nemo/**/*
>          - pkgs/by-name/ne/nemo-*/**/*
>  
> +"6.topic: darwin":

Oh, that’s a shame. Do you know if there’s any way to get both of them to cooperate? Maybe we should just drop this commit if not, although I think ofborg’s heuristic isn’t particularly great.
