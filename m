From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: adds programs.hyprland.withUWSM option
Date: Fri, 15 Nov 2024 09:03:32 +0000
Message-ID: <355959.c2478284287@nixpkgs.nixlore.dev>
In-Reply-To: <355959@nixpkgs.nixlore.dev>
References: <355959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355959#issuecomment-2478284287
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try using mkIf. I assume `if else` causes an infinite recursion here?

Done, and it works. Not really happy with the look though, condition and its inverted condition.
