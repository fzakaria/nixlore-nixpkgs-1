From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: update to latest
Date: Tue, 19 Mar 2024 12:24:45 +0000
Message-ID: <290138.rc1530262572@nixpkgs.nixlore.dev>
In-Reply-To: <290138.patch.9cd2f3f91a3c@nixpkgs.nixlore.dev>
References: <290138@nixpkgs.nixlore.dev> <290138.patch.9cd2f3f91a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290138#discussion_r1530262572
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

For `wrangler` in this `node-packages.nix` file, I see `sources."workerd-1.20240304.0"` in `dependencies`, which is consistent with [upstream](https://github.com/cloudflare/workers-sdk/blob/wrangler%403.34.2/pnpm-lock.yaml#L975-L977). But in `overrides.nix` file, I see workerd versions are still `version = "1.20240129.0";` and those may need to be updated as well?
