From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser segfaults when saving an image on wayland
Date: Sat, 27 Apr 2024 14:32:29 +0000
Message-ID: <307095.c2080793595@nixpkgs.nixlore.dev>
In-Reply-To: <307095@nixpkgs.nixlore.dev>
References: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2080793595
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tor-browser 13.0.13 saves on wayland with a clean `~/.config/dconf` and `programs.dconf.enable = lib.mkForce false;`
