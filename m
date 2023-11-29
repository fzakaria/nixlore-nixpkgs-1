From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Wed, 29 Nov 2023 18:32:56 +0000
Message-ID: <269983.c1832484177@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1832484177
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur To be clear, that comment has nothing to do with why this was reverted. Totally separate concern.

Anyway, I think you have that backwards? That comment was about services ordered `systemd-tmpfiles-setup -> foo`, but you're describing an ordering that goes the other way `sysusers -> systemd-tmpfiles-setup`. So that's not what I was worried about. But again, I'm fairly confident the impact of that worry is practically zero.
