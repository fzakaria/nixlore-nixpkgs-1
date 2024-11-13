From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: add .desktop
Date: Wed, 13 Nov 2024 07:01:55 +0000
Message-ID: <355282.r2432093152@nixpkgs.nixlore.dev>
In-Reply-To: <355282@nixpkgs.nixlore.dev>
References: <355282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355282#pullrequestreview-2432093152
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, there's an easier way to do this.

You can use the copyDesktopItem hook and it will copy the desktop files automatically.

Search through nixpkgs, you'll find some useful examples.
