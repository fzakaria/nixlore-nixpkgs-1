From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprlandPlugins.hypr-dynamic-cursors
Date: Thu, 19 Dec 2024 11:59:54 +0000
Message-ID: <366182.c2553561953@nixpkgs.nixlore.dev>
In-Reply-To: <366182@nixpkgs.nixlore.dev>
References: <366182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366182#issuecomment-2553561953
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the time the reason for not building is: Hyprland version is bumped recently, but the plugin wasn't. 

Once the plugin update is available we just bump it and that fixes the build.

> Should I close this then?
> (I assume everything from master is eventually merged into nixos-unstable)

Yes, if it builds on master, the update probably got recently merged. It will come down to unstable eventually.
