From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ArchiSteamFarm_5.4.13.4_=E2=86=92_5.5.0.11?=
Date: Sun, 24 Dec 2023 02:35:02 +0000
Message-ID: <276387.c1868417426@nixpkgs.nixlore.dev>
In-Reply-To: <276387@nixpkgs.nixlore.dev>
References: <276387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276387#issuecomment-1868417426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it now uses .NET 8 which probably made all existing plugins incompatible

The package/module has no official way to use plugins, so there is no way to use them unless people are using overlays which should be constructed in a smart way to re-use the same methods as archisteamfarm does.

Anyway, here is the update #276410
