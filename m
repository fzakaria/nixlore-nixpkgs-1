From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 44.1 -> 45.0
Date: Sun, 10 Nov 2024 17:39:51 +0000
Message-ID: <354900.c2466821426@nixpkgs.nixlore.dev>
In-Reply-To: <354900@nixpkgs.nixlore.dev>
References: <354900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354900#issuecomment-2466821426
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK the Hyprland package maintainers decided that we should not wait for plugins for the main bump. We should perhaps wait for branch-off then as that's spre to break many setups but I'll let them decide on that.

It looks like some have been updated already, we just need to bump them in here so we don't unnecessarily break packages. 

- https://github.com/outfoxxed/hy3/releases/tag/hl0.45.0
- https://github.com/hyprwm/hyprland-plugins/commit/844eb98250da448e17471f20beed23a5f5d33a3a

EDIT: sorry, haven't dealt with the plugin derivations here so not too familiar with its dependency structure. I guess @fufexan will have a better opinion.
