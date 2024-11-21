From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.12.16 -> 0.14.4
Date: Thu, 21 Nov 2024 08:51:53 +0000
Message-ID: <355366.c2490413908@nixpkgs.nixlore.dev>
In-Reply-To: <355366@nixpkgs.nixlore.dev>
References: <355366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355366#issuecomment-2490413908
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is your patch supposed to disable the update too?

`.bundle.createUpdaterArtifacts = false` on [this](https://github.com/NixOS/nixpkgs/blob/a42b32c15c57dd6f33f9c6d6be0fec18a744cc54/pkgs/by-name/gi/gitbutler/package.nix#L52) line should. Guess this is another weird thing from Tauri v2 :/
