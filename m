From: "Flawake" <Flawake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: FontAsset.cs and Liberation Sans Do Not Exist
Date: Sun, 15 Jun 2025 22:25:44 +0000
Message-ID: <412803.c2974723451@nixpkgs.nixlore.dev>
In-Reply-To: <412803@nixpkgs.nixlore.dev>
References: <412803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412803#issuecomment-2974723451
X-GitHub-Login: Flawake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same issue with my unity, tested on multiple 6000.x versions. I can confirm that the these issues are not present on:
linux-mint
and flatpak (on nixos)

I have forced unity to run on vulkan backend since the editor crashed on openGL rendering. Altough I don't expect that to make any difference.

Hope this was helpful :)
