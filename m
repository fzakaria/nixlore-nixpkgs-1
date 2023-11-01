From: "ray-holmium" <ray-holmium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Wed, 01 Nov 2023 20:20:31 +0000
Message-ID: <261805.c1789619091@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-1789619091
X-GitHub-Login: ray-holmium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been daily driving this for about a week with no major issues. One small issue: Occasionally at launch, mercury has created a new user profile and switched to it by default. The old profile still remains and can be switched back to. I cannot reliably reproduce this issue but I believe it occurs occasionally after running `nix flake update; nixos-rebuild switch`.

I'd be happy to help with further testing, but I'm a bit of a n00b so just let me know what needs to be done.
