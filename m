From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Wed, 12 Jun 2024 18:44:33 +0000
Message-ID: <319131.c2163687764@nixpkgs.nixlore.dev>
In-Reply-To: <319131@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#issuecomment-2163687764
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I just remembered, we still need to provide *some* amount of info for `hyprctl version`, otherwise we can't fix #317234. We can set `TAG = finalAttrs.src.rev;` and `BRANCH = "main";`.
Though I'd still like to provide both the date and the commit somehow, even if they're manually populated. Otherwise I can cook up an update script to get those.
