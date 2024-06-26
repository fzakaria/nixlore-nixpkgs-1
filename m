From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 26 Jun 2024 19:53:05 +0000
Message-ID: <277531.c2192515554@nixpkgs.nixlore.dev>
In-Reply-To: <277531@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#issuecomment-2192515554
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox 
> Is it correct for the executable to be in /libexec instead of /bin/?

I think so because that's following directly what [upstream does](https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/blob/main/meson.build#L71) and thus what the upstream `contrib` [files expect](https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/blob/main/contrib/systemd/xdg-desktop-portal-termfilechooser.service.in#L9) (although we don't use them, others might also have build something, based on this assumption).
