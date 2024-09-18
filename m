From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages/vimPlugins: update on 2024-09-16
Date: Wed, 18 Sep 2024 13:51:58 +0000
Message-ID: <342196.rc1765103450@nixpkgs.nixlore.dev>
In-Reply-To: <342196.rc1764640819@nixpkgs.nixlore.dev>
References: <342196@nixpkgs.nixlore.dev> <342196.rc1764640819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342196#discussion_r1765103450
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
> @@ -7,10 +7,6 @@
>          "date": "2021-12-07",
>          "new": "cmp-tmux"
>      },
> -    "taskwarrior": {
> -        "date": "2024-08-13",
> -        "new": "taskwarrior3 or taskwarrior2"
> -    },

Will it keep regenerating these changes if we keep dropping the commit? I left ti just because it looks like it was reordering the files to match the expected order
