From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: use electron_27
Date: Thu, 26 Oct 2023 11:44:44 +0000
Message-ID: <263531.rc1373024939@nixpkgs.nixlore.dev>
In-Reply-To: <263531.rc1372800927@nixpkgs.nixlore.dev>
References: <263531@nixpkgs.nixlore.dev> <263531.rc1372800927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263531#discussion_r1373024939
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

So it was only held back to `electron_24` instead of always using latest because of newer versions being unable to screenshare

If that's fixed I would actually be inclined to always use latest until it becomes a problem again rather than hardcoding `electron_27` anywhere

Thoughts?

(Edit: I regret not putting a comment in the derivation to explain why it was on older Electron to begin with and to clarify when it can be reverted... apologies for that)
