From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 01:08:37 +0000
Message-ID: <330303.c2253689022@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2253689022
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it’s trying to copy libraries into the bundle, we can probably just skip it. Nix application bundles usually depend on the store anyway.
