From: "postsolar" <postsolar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: Allow enabling text-input-v3 for electron apps using wayland
Date: Wed, 23 Apr 2025 09:33:35 +0000
Message-ID: <394395.c2823680020@nixpkgs.nixlore.dev>
In-Reply-To: <394395@nixpkgs.nixlore.dev>
References: <394395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394395#issuecomment-2823680020
X-GitHub-Login: postsolar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> V3 in electron apps currently doesn't support continuously backspacing all the way, it will get stuck

But neither does v1? With `google-chrome-stable --enable-wayland-ime --wayland-text-input-version=1 --disable-features=WaylandTextInputV3` backspace in the address bar is still getting stuck on Hyprland.
