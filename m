From: "lumpsoid" <lumpsoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting obsidian causing nvidia gpu process crash on wayland
Date: Fri, 11 Oct 2024 09:21:41 +0000
Message-ID: <346881.c2407000534@nixpkgs.nixlore.dev>
In-Reply-To: <346881@nixpkgs.nixlore.dev>
References: <346881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346881#issuecomment-2407000534
X-GitHub-Login: lumpsoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been switching to x11 to work on the project.
Today wanted to check this fact 

> Actually, NIXOS_OZONE_WL = "1"; is what's causing the problem.

but it started normally for some reason, didn't update either flake.lock for this project or nixos configuration, so not really sure what happened, sorry
