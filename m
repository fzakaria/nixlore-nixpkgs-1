From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: many rtkit warnings
Date: Fri, 14 Feb 2025 15:47:10 +0000
Message-ID: <382076.c2659672391@nixpkgs.nixlore.dev>
In-Reply-To: <382076@nixpkgs.nixlore.dev>
References: <382076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382076#issuecomment-2659672391
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a pipewire config change that would also silence the warnings, by making it stop trying to talk to rtkit? Looks like libpipewire-module-rt has an option `rtkit.enabled` which defaults to true, so setting it to false in the three configs (pipewire, pipewire-pulse, wireplumber; maybe more with further services enabled, I'm not sure) would probably also silence the warnings by making them stop trying to talk to RTKit.
