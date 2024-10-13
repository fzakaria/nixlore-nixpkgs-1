From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team-list: establish the Darwin team
Date: Sun, 13 Oct 2024 03:00:13 +0000
Message-ID: <348183.rc1797970019@nixpkgs.nixlore.dev>
In-Reply-To: <348183.rc1797958871@nixpkgs.nixlore.dev>
References: <348183@nixpkgs.nixlore.dev> <348183.rc1797958871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348183#discussion_r1797970019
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

No, currently there isn't a way to get them to cooperate.

We that the same issue with the bsd label and the decision was for that label to be managed by ofborg.

https://github.com/NixOS/nixpkgs/pull/164504, https://github.com/NixOS/nixpkgs/pull/164517
