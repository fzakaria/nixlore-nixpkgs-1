From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: adds programs.hyprland.withUWSM option
Date: Thu, 14 Nov 2024 19:03:06 +0000
Message-ID: <355959.c2477198208@nixpkgs.nixlore.dev>
In-Reply-To: <355959@nixpkgs.nixlore.dev>
References: <355959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355959#issuecomment-2477198208
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oof, so if... else does not work under mkMerge?

Try using mkIf. I assume `if else` causes an infinite recursion here?
