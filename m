From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdesktopenv: 2.5.1 -> 2.5.2-23-gbb0a127a8
Date: Sun, 08 Jun 2025 13:51:29 +0000
Message-ID: <414552.c2954090909@nixpkgs.nixlore.dev>
In-Reply-To: <414552@nixpkgs.nixlore.dev>
References: <414552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414552#issuecomment-2954090909
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks `services.xserver.desktopManager.cde.enable = true` and `services.displayManager.defaultSession = "CDE"` but I wouldn't recommend switching to a CDE desktop.
