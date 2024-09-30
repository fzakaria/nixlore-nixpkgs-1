From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] :house_with_garden: Home Assistant Refresh
Date: Mon, 30 Sep 2024 19:37:16 +0000
Message-ID: <340251.rc1781647892@nixpkgs.nixlore.dev>
In-Reply-To: <340251.rc1781547440@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev> <340251.rc1781547440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251#discussion_r1781647892
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -398,7 +406,7 @@ in {
>              themes = "!include_dir_merge_named themes";
>            };
>            http = {};
> -          feedreader.urls = [ "https://nixos.org/blogs.xml" ];

It's an example, and I think pointing to the nix tag at lobsters is much more interesting than the announcements on the homepage.
