From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Tue, 14 May 2024 01:44:15 +0000
Message-ID: <304349.c2109120750@nixpkgs.nixlore.dev>
In-Reply-To: <304349@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#issuecomment-2109120750
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently mpv uses that dreadful `darwin.apple_sdk.callPackage` instead of plain `callPackage`. It makes the migration impossible.

~~It can still be migrated, just changing the path to callPackage accordingly~~
