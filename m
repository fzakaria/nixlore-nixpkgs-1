From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wofi: emojis not visible
Date: Mon, 28 Apr 2025 18:37:15 +0000
Message-ID: <401056.c2836150512@nixpkgs.nixlore.dev>
In-Reply-To: <401056@nixpkgs.nixlore.dev>
References: <401056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401056#issuecomment-2836150512
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely this: https://github.com/NixOS/nixpkgs/blob/5ab83bd9d4408d626fc582e00e61b8bac7e19bf6/nixos/modules/services/misc/graphical-desktop.nix#L50

And cacheDir option.
