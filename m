From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad: Segmentation fault
Date: Tue, 08 Apr 2025 08:47:10 +0000
Message-ID: <392387.c2785699775@nixpkgs.nixlore.dev>
In-Reply-To: <392387@nixpkgs.nixlore.dev>
References: <392387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392387#issuecomment-2785699775
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was not with KiCad but apparently with my graphical configuration.
I changed a bit of my config in hopes it would help and… viola - It works now.

https://github.com/micartey/nixos/commit/1b4433553bd6cccc97450cdf051344e8c7cf2af5
