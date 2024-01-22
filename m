From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: 3.8.6.50504 -> 3.8.7.50507
Date: Mon, 22 Jan 2024 11:58:53 +0000
Message-ID: <282870.rc1461758800@nixpkgs.nixlore.dev>
In-Reply-To: <282870.patch.a867b1df05fd@nixpkgs.nixlore.dev>
References: <282870@nixpkgs.nixlore.dev> <282870.patch.a867b1df05fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282870#discussion_r1461758800
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -124,3 +125,4 @@ in buildFHSEnvBubblewrap {
>    # Since "insync start" command starts a daemon, this daemon should die with it.
>    dieWithParent = false;
>  }
> +

please don't add a tailing newline
