From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Mon, 03 Jun 2024 19:27:18 +0000
Message-ID: <316918.rc1624943109@nixpkgs.nixlore.dev>
In-Reply-To: <316918.rc1624921180@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev> <316918.rc1624921180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#discussion_r1624943109
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -25,6 +25,7 @@
>  , version
>  , extraPatches ? [ ]
>  , pluginOverrides ? { }
> +, deprecatedPlugins ? [ "absubmit" ]

> Is there a reason why anyone would want to override this? If no, I'd push that one down inside the `let`.

Maybe that's too much, but what I was thinking about was that someone may wish to launch a absubmit server locally and point the plugin to their local instance, and then they would want to use this plugin, and override this list.

If you think I went to far I'll remove it.
