From: "Crdr0122" <Crdr0122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: Allow enabling text-input-v3 for electron apps using wayland
Date: Fri, 25 Apr 2025 18:13:13 +0000
Message-ID: <394395.c2831100163@nixpkgs.nixlore.dev>
In-Reply-To: <394395@nixpkgs.nixlore.dev>
References: <394395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394395#issuecomment-2831100163
X-GitHub-Login: Crdr0122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > V3 in electron apps currently doesn't support continuously backspacing all the way, it will get stuck
> 
> But neither does v1? With `google-chrome-stable --enable-wayland-ime --wayland-text-input-version=1 --disable-features=WaylandTextInputV3` backspace in the address bar is still getting stuck on Hyprland.

Sorry, then I may have been mistaken since I don't really use hyprland that often. I dont think this does changes the point in the issue and a way to globally enable v3 for electron apps is great
