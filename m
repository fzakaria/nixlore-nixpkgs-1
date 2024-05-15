From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Wed, 15 May 2024 08:52:51 +0000
Message-ID: <309075.c2111937382@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2111937382
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Merging should not be needed, just use `https://gitlab.freedesktop.org/xorg/xserver/-/commit/5acdc7b6bdb0722e7afd276f3ae538b6195f0baa.patch` and `https://gitlab.freedesktop.org/xorg/xserver/-/commit/814dd61c1b46a8a0c4a76587dd786819180f6976.patch`?

The first commit is enough for the backport. My assumption was that this PR is still "Draft" and there is no need to fix this right now, but it appears that this is still a draft PR since Xwayland needs fixing first. #311886
