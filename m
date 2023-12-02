From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: use wrapGAppsHook to fix swaybar svg icons
Date: Sat, 02 Dec 2023 00:46:44 +0000
Message-ID: <271554.c1836964609@nixpkgs.nixlore.dev>
In-Reply-To: <271554@nixpkgs.nixlore.dev>
References: <271554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271554#issuecomment-1836964609
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm going to convert this to draft since I seem to have somehow regressed i3status formatting? I don't know how, but `master` swaybar uses formatting correctly, but this seems to default to no formatting. I'll look into if this is some weirdness with home-manager or a real regression somehow by adding this.
