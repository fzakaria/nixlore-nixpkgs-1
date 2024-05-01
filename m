From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.1.8 -> 2.2.1
Date: Wed, 01 May 2024 21:17:00 +0000
Message-ID: <291484.rc1586840028@nixpkgs.nixlore.dev>
In-Reply-To: <291484.patch.c9e25644450b@nixpkgs.nixlore.dev>
References: <291484@nixpkgs.nixlore.dev> <291484.patch.c9e25644450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291484#discussion_r1586840028
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix

You need to add `darwin.apple_sdk.frameworks.System` to the inputs (by adding `System` and also modifying the espanso call in `all-packages.nix`
