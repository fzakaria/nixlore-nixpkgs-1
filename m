From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Wed, 14 Aug 2024 05:06:16 +0000
Message-ID: <318892.rc1716315448@nixpkgs.nixlore.dev>
In-Reply-To: <318892.rc1716113674@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.rc1716113674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1716315448
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
> @@ -7,6 +7,10 @@
>          "date": "2021-12-21",
>          "new": "cmp-tmux"
>      },
> +    "taskwarrior": {
> +        "date": "2024-08-13",
> +        "new": "taskwarrior3 or taskwarrior3"

> Is this supposed to be "taskwarrior2 or taskwarrior3"?

Yes it is. Thanks for catching that!
