From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprland: 0.41.2 -> 0.42.0; aquamarine: 0.2.0 -> 0.3.1
Date: Wed, 07 Aug 2024 22:56:33 +0000
Message-ID: <333074.c2274485186@nixpkgs.nixlore.dev>
In-Reply-To: <333074@nixpkgs.nixlore.dev>
References: <333074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333074#issuecomment-2274485186
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW [some hyprland-rs stuff](https://github.com/search?q=Client%3A%3Aget_active%28%29+language%3Arust+hyprland&type=code) is going to break from https://github.com/hyprwm/Hyprland/pull/7104

Fixed in https://github.com/hyprland-community/hyprland-rs/pull/258 but downstream projects will have to update to it.
