From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sat, 31 May 2025 12:01:05 +0000
Message-ID: <367433.c2925079360@nixpkgs.nixlore.dev>
In-Reply-To: <367433@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#issuecomment-2925079360
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks the following use-case [here](https://git.fricloud.dk/fricloud/server-configs/src/commit/eb034b35d9d28c576f367f1d0ef62f707f8d26b9/machines/gerd/services/nextcloud.nix#L93-L97), where I utilize `nextcloud-setup` to reset the admin users password. I can't even do it by hand anymore, as the `OC_PASS` is no longer being preserved.

Are there any good ways to mitigate this?

EDIT: I've made a issue here https://github.com/NixOS/nixpkgs/issues/412675
