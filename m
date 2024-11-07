From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse gets killed whenever something tries to use it
Date: Thu, 07 Nov 2024 10:30:13 +0000
Message-ID: <334140.c2461869659@nixpkgs.nixlore.dev>
In-Reply-To: <334140@nixpkgs.nixlore.dev>
References: <334140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334140#issuecomment-2461869659
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a similar bug on hyprland enabled via home-manager, and I expect the same issue to be present if hyprland was enabled in nixos:
https://github.com/nix-community/home-manager/issues/6044
I tried enabling rtkit (by that I mean it was already enabled) and the issue was not fixed, also, when I try to play a youtube video, I do not notice pipewire-pulse crashing, its systemd logs show that its up and running. However the youtube video cannot play as it cannot connect to pipewire-pulse. When I tried to run pavucontrol, I noticed that it was stuck trying to look for pulseaudio. So my assumtion is that hyprland cannot access pipewire or pulseaudio, I was talking about this with a few people, one of them mentioned dbus access, however I dont know any more debugging steps I can take at this moment to confirm or deny the cause, several other people are experiencing this issue on hyprland and XFCE.
