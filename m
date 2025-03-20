From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.spotifyd` generates incorrect/incomplete systemd service
Date: Thu, 20 Mar 2025 15:23:55 +0000
Message-ID: <354825.c2740840169@nixpkgs.nixlore.dev>
In-Reply-To: <354825@nixpkgs.nixlore.dev>
References: <354825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354825#issuecomment-2740840169
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, there is a similar issue with squeezelite, and this module definition seems to fix it: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2740328077

I don't know how elegant a solution it is, though.
