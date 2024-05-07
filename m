From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Tue, 07 May 2024 21:40:46 +0000
Message-ID: <309075.c2099356164@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2099356164
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like swaylock and hyprlock are broken on 0.40.0, so probably makes sense to include the fix: https://github.com/hyprwm/Hyprland/issues/5913
