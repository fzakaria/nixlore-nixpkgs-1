From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sat, 23 Mar 2024 18:26:40 +0000
Message-ID: <268378.rc1536673459@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1500541587@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1500541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1536673459
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix

I really appreciate the work you've done here @fazo96!  I've been working on getting _any kind of_ ML image generator up and running in Nix for the past 5 weeks or so, and this got me the closest by far.

I have a working version that builds upon this branch [in my dotfiles](https://github.com/loganbarnett/dotfiles/tree/36b903679b2b64deb1fd675cd05dc74eb27a6f36/).  This includes the files used here - sorry I don't know how to quickly iterate with `nixpkgs` directly.  In case someone else is looking for a head start, some highlights include [lithium.nix](https://github.com/loganbarnett/dotfiles/tree/36b903679b2b64deb1fd675cd05dc74eb27a6f36/nix/hosts/lithium.nix), [comfyui-server.nix](https://github.com/loganbarnett/dotfiles/tree/36b903679b2b64deb1fd675cd05dc74eb27a6f36/nix/hacks/comfyui-services-web-apps/comfyui.nix), [comfyui/package.nix](https://github.com/loganbarnett/dotfiles/tree/36b903679b2b64deb1fd675cd05dc74eb27a6f36/nix/hacks/comfyui/package.nix), and [comfyui.nix](https://github.com/loganbarnett/dotfiles/tree/36b903679b2b64deb1fd675cd05dc74eb27a6f36/nix/hacks/comfyui-services-web-apps/comfyui.nix).  My intention is to move these back into the PR here.  Just fair warning though:  I've haven't looked into or followed any sort of style or contributing guide yet, so these files probably can't go back raw.  I'm also not committing to resolving all of the comments here, but I hope I can help move things forward :)

Also thanks to you reviewers too!  I've seen your names on many-at-ticket and commit.
