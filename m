From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team-list: establish the Darwin team
Date: Sun, 13 Oct 2024 02:38:49 +0000
Message-ID: <348183.rc1797958871@nixpkgs.nixlore.dev>
In-Reply-To: <348183@nixpkgs.nixlore.dev>
References: <348183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348183#discussion_r1797958871
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -21,6 +21,14 @@
>          - pkgs/by-name/ne/nemo/**/*
>          - pkgs/by-name/ne/nemo-*/**/*
>  
> +"6.topic: darwin":

I'd suggest removing the darwin label from ofborg if it is going to be added here, ofborg adds it based on the PR title but the action will remove labels that don't have a path match.
