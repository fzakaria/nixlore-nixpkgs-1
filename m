From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 22:05:58 +0000
Message-ID: <392471.rc2010988244@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2009381789@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2009381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010988244
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -283,19 +283,6 @@ in
>      ];
>    };
>  
> -  # The GitHub repository returns 404, which breaks the update script

Sorry, thought I added them to new definitions.. but might be dropping the plugins if we don't point to the new repos I found.
