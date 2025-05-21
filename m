From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Plasma6 Screenshare Portal is not avalible on KDE for wayland (and other applications)
Date: Wed, 21 May 2025 23:13:33 +0000
Message-ID: <407809.c2899476092@nixpkgs.nixlore.dev>
In-Reply-To: <407809@nixpkgs.nixlore.dev>
References: <407809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407809#issuecomment-2899476092
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone managed to fix their issue because they were using environment.sessionVaribles with mkForce which broke xdg portals, that isn’t causing my problem because I do not use mkForce for my environment.sessionVaribles, I would MASSIVELY appreciate it if someone could look at my config and tell me what could potentially be the cause? I already tried alot of debugging and I am a bit lost:
https://github.com/SpiderUnderUrBed/nixos-files
https://github.com/SpiderUnderUrBed/home-manager
