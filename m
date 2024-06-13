From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Thu, 13 Jun 2024 16:32:03 +0000
Message-ID: <319131.r2116290682@nixpkgs.nixlore.dev>
In-Reply-To: <319131@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#pullrequestreview-2116290682
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.41.1 has a new dependency [hyprutils](https://github.com/hyprwm/hyprutils). Build fails as-is right now

Edit: Got it to work with [this package](https://github.com/NixOS/nixpkgs/commit/5c0406eed2d24f6d28138c6ce1bbb4195a4cd003) if you want to copy it. Make sure to add `meta.maintainers` and add the package to `buildInputs`.
