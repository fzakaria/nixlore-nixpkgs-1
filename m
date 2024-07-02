From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2024-07-02
Date: Tue, 02 Jul 2024 13:02:04 +0000
Message-ID: <323990.rc1662476107@nixpkgs.nixlore.dev>
In-Reply-To: <323990.rc1662225374@nixpkgs.nixlore.dev>
References: <323990@nixpkgs.nixlore.dev> <323990.rc1662225374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323990#discussion_r1662476107
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
> @@ -12,7 +12,7 @@
>          "new": "vim-fern"
>      },
>      "gina-vim": {
> -        "date": "2024-06-19",

The date is used in the warning message (see [here](https://github.com/NixOS/nixpkgs/blob/ae472bb7f0e7aa6d3b87261f2913d1d038ebfa06/pkgs/applications/editors/vim/plugins/aliases.nix#L33-L35)).
I am not sure why we need to update it though...
@teto do you have an idea ?
