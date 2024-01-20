From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Sat, 20 Jan 2024 23:26:45 +0000
Message-ID: <277220.c1902389682@nixpkgs.nixlore.dev>
In-Reply-To: <277220@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#issuecomment-1902389682
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

given the PR this replaces had some users preemptively using the changes I'll leave [this here](https://github.com/nu-nu-ko/crystal/blob/bb131cb5f5ba0cbb4099e86358ede80ae026b135/mods/services/jellyfin.nix#L25) as reference for how I've been testing / making use of the changes myself.

small update to this, cant recommend using the jellyfin(package) ver from this on unstable since some changes have borked hw transcodes with it, will be fine once merged of course.
