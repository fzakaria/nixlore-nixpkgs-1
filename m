From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Wed, 11 Jun 2025 18:23:14 +0000
Message-ID: <413785.c2963773939@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2963773939
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Testing matrix for Linux

* GTK-based (e.g. GNOME) x11 and Wayland
* QT-based (e.g. Plasma) x11 and Wayland

1. Ensure everything operates and custom window decorations are visible.
2. Ensure there's no upgrade message that pops up at the start.
