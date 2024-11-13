From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Wed, 13 Nov 2024 12:21:41 +0000
Message-ID: <355416.c2473459162@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2473459162
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would work only if `XDG_SESSION_DESKTOP` is set and only if it is set to `Hyprland`. Uwsm does that (it takes the first item of `XDG_CURRENT_DESKTOP`), but other solutions may not. 

 _Originally posted by @Vladimir-csp in [0021223](https://github.com/NixOS/nixpkgs/commit/0021223389162bffd43b58d466a925087181abf4#r149014092)_

I suppose so, but why Hyprland does not set the variable by default (as in force it)? @fufexan
