From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch on darwin-x86_64 doesn't render correctly
Date: Tue, 30 Jan 2024 02:15:54 +0000
Message-ID: <284271.c1915939563@nixpkgs.nixlore.dev>
In-Reply-To: <284271@nixpkgs.nixlore.dev>
References: <284271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284271#issuecomment-1915939563
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's been that way for a while. https://github.com/NixOS/nixpkgs/issues/253545 was reported previously, but didn't realize it was x86 specific when looking at it before. But, similar to what I responded with in that issue... it appears NixOS is reporting that information about OS version with your nix-info command, too. Which seems like a darwin x86 thing with nix?
