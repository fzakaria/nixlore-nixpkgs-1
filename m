From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 1.0.2 -> 1.0.3
Date: Thu, 25 Jul 2024 08:45:09 +0000
Message-ID: <308180.c2249797267@nixpkgs.nixlore.dev>
In-Reply-To: <308180@nixpkgs.nixlore.dev>
References: <308180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308180#issuecomment-2249797267
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version bump changes some detail in the build system (https://github.com/ximion/appstream/pull/620) and breaks downstream users of `appstream-qt` on `staging-next` (#328673): https://hydra.nixos.org/build/267318864/nixlog/1/tail
I'm not familiar enough with nix and meson to propose a fix though.
