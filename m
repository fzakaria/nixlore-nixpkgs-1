From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 18:10:00 +0000
Message-ID: <352304.c2447972446@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2447972446
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eyJhb does [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6) also not work for you?

This DOES work for me. Full rebuild, reboot, and I can get the SteamVR inside my headset.
I've also double checked https://github.com/NixOS/nixpkgs/pull/351928 , full rebuild, full reboot, and it works inside SteamVR.

AFAIK all the times I've ran the bisect wit h`--first-parent`, I end up at that merge, and I haven't dug further (at least not anything meaningful).
