From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Tue, 08 Oct 2024 23:49:24 +0000
Message-ID: <334243.c2401003552@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2401003552
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right; I guess it can be a simple script doing some `plist` manipulation on `$SDKROOT` (or was it `$DEVELOPER_DIR`?). I was just thinking that it would be good to have as a reusable component for other packages. We do quite a bit of patching `sw_vers` calls already that would be nice to avoid.
