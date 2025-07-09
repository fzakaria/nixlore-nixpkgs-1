From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] attic-client: 0-unstable-2025-07-01 -> 0-unstable-2025-07-08, use nix 2.28, fix updateScript
Date: Wed, 09 Jul 2025 13:26:51 +0000
Message-ID: <423483.c3052675905@nixpkgs.nixlore.dev>
In-Reply-To: <423483@nixpkgs.nixlore.dev>
References: <423483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423483#issuecomment-3052675905
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script was broken? Are you referring to [this issue](https://github.com/NixOS/nixpkgs/pull/411017#issuecomment-2909927874)?

No, the problem I encountered was that the `cargoHash` wasn't updated. And since `nix-update` automatically takes care of that and can also update to unstable versions, I just used that instead of the custom script.
