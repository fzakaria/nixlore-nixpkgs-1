From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.videoclip: init at 0-unstable-2024-03-08
Date: Wed, 01 May 2024 10:50:16 +0000
Message-ID: <269272.r2033442180@nixpkgs.nixlore.dev>
In-Reply-To: <269272@nixpkgs.nixlore.dev>
References: <269272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269272#pullrequestreview-2033442180
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for the contribution!  :purple_heart: 

This could likely be simplified using [`buildLua`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/mpv/scripts/buildLua.nix), a build helper in `mpvScripts`
