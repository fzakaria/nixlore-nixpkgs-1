From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/obs-studio: optionally enable v4l2loopback
Date: Sun, 22 Sep 2024 15:59:26 +0000
Message-ID: <312112.c2366848728@nixpkgs.nixlore.dev>
In-Reply-To: <312112@nixpkgs.nixlore.dev>
References: <312112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312112#issuecomment-2366848728
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now it's complaining about the missing `pantheon-tweaks.nix`. Why does that has to do with this PR ?
> 
> ```
> error: path '/home/runner/work/nixpkgs/nixpkgs/nixos/modules/programs/pantheon-tweaks.nix' does not exist
> ```

My guess is that when I rebased the repo with master I must've brought that line with me, it was still mixed with my commit, when I checked files changed, I did it again from scratch and there doesnt seem to be traced of any file modification other than adding "obs-studio" to module list, so hopefully the error dissapears, sorry for the inconvenience, i'm still learning git.

I looked into lib.mdDoc failing, and I found out that it looks like it is a deprecated function, so I replaced it with the description for obs-studio instead.
