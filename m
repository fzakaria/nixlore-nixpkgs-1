From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages/vimPlugins: update on 2024-09-16
Date: Wed, 18 Sep 2024 08:40:51 +0000
Message-ID: <342196.rc1764640819@nixpkgs.nixlore.dev>
In-Reply-To: <342196.patch.c74dd26cc1ae@nixpkgs.nixlore.dev>
References: <342196@nixpkgs.nixlore.dev> <342196.patch.c74dd26cc1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342196#discussion_r1764640819
X-GitHub-Login: PerchunPak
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

Drop 72447c33ed32c437992496936848fc9b0e7a6b26 please, it is useless (or squash it with 28bc9ba3c6158ed3d92242184e2e5468168ff6c2). The functionality, that is done by this commit is broken and will be fixed by #336137
