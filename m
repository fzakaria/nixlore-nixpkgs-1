From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Default Invalid Session Entry
Date: Thu, 14 Nov 2024 15:14:45 +0000
Message-ID: <355912.c2476663290@nixpkgs.nixlore.dev>
In-Reply-To: <355912@nixpkgs.nixlore.dev>
References: <355912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355912#issuecomment-2476663290
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The breaking changes listed on the [release](https://github.com/hyprwm/Hyprland/releases/tag/v0.45.0) page also do not mention the introduction of uwsm.

Because uwsm was introduced [after the release](https://github.com/hyprwm/Hyprland/compare/v0.45.0...main).

I'm not sure why the systemd session file appears, as it's not explicitly defined in `passthru.providedSessions`. I can add a patch that removes it until the next release though.

The fact that it's selected by default is most likely because of the the display manager's ordering.
