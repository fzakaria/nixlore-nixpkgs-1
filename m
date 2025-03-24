From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 02:43:39 +0000
Message-ID: <392471.rc2009382493@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009382493
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3704,19 +3704,6 @@ in
>      dependencies = [ self.denops-vim ];
>    };
>  
> -  # The GitHub repository returns 404, which breaks the update script

Same
