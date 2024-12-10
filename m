From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: add native Wayland option
Date: Tue, 10 Dec 2024 15:56:35 +0000
Message-ID: <363908.c2532136295@nixpkgs.nixlore.dev>
In-Reply-To: <363908@nixpkgs.nixlore.dev>
References: <363908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363908#issuecomment-2532136295
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't test it on wayland, but both packages build with and without `nativeWayland = true`, changes look good

I forgot to mention that I have verified that `nativeWayland true;` prevents the application from looking very pixelated (due to the application currently defaulting to XWayland) on Hyprland.
