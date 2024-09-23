From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 23 Sep 2024 14:12:21 +0000
Message-ID: <336824.c2368396712@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2368396712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does dotnet-runtime need to retain the dependency on the setup hook at runtime?

eg right now ArchiSteamFarm uses this https://github.com/NixOS/nixpkgs/blob/d40eb2f76888d5936a1f91ebce4c01f34ae43f10/pkgs/applications/misc/ArchiSteamFarm/default.nix#L23C3-L23C17 and through that has a dependency on xmlstarlet which I didn't have on my system before.
