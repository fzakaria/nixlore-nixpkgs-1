From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 16:36:13 +0000
Message-ID: <331150.c2346765176@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2346765176
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this might be a side effect of no longer setting `APPIMAGE` on `makeWrapper`:
https://github.com/Nexus-Mods/NexusMods.App/blob/8b7f01461623cbf1f5f21f3a341971805c07acd5/src/NexusMods.CrossPlatform/Process/OSInteropLinux.cs#L41-L50
