From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: dark background
Date: Sun, 16 Feb 2025 12:40:31 +0000
Message-ID: <382543.c2661414324@nixpkgs.nixlore.dev>
In-Reply-To: <382543@nixpkgs.nixlore.dev>
References: <382543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382543#issuecomment-2661414324
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using amdvlk? Then remove that and it should work (by default the vulkan driver is Radv from Mesa).
