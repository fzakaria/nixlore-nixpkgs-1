From: "solitudealma" <solitudealma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Fri, 20 Sep 2024 13:11:41 +0000
Message-ID: <285941.c2363707377@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2363707377
X-GitHub-Login: solitudealma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are likely missing DOTNET_ROOT env var. I sadly didn't get to make the PR yet, real life happens. I already started though, using the existing godot_4 as base / overrides.
> 
> If you want a working app right now, either use the Nyx overlay linked above or copy it's code to build your own version. It has all the necessary stuff like env vars and paths set (try with `nix run github:chaotic-cx/nyx/nyxpkgs-unstable#godot_4-mono`)

Thank you for your efforts. I plan to use the version that does not include C# first, that is, use GDScript to make some games. After all, most tutorials are of this type. I don’t know C#, but if i learn together, it would be nice to try Unity. But after following a tutorial today, I feel that Godot is really fun, and I hope it will get better and better. In addition, I encountered a problem. I was on Hyprland v0.42, and found that the color picker of the label node would cause Hyprland to get stuck, but the music in the browser was still playing. It didn’t look like it was stuck. It should be the pop-up window or pop-up box that caused some problems. Should I go to Godot or Hyprland to file an issue?
