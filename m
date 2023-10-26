From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: use electron_27
Date: Thu, 26 Oct 2023 12:03:55 +0000
Message-ID: <263531.rc1373047296@nixpkgs.nixlore.dev>
In-Reply-To: <263531.rc1372800927@nixpkgs.nixlore.dev>
References: <263531@nixpkgs.nixlore.dev> <263531.rc1372800927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263531#discussion_r1373047296
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -8,7 +8,7 @@
>  , nodejs
>  , fetchYarnDeps
>  , fixup_yarn_lock
> -, electron_24
> +, electron_27

I'll go ahead and merge this for now, but I'll open a new PR to discuss in the next few days
