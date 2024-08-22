From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: fix build
Date: Thu, 22 Aug 2024 10:58:53 +0000
Message-ID: <336512.c2304379295@nixpkgs.nixlore.dev>
In-Reply-To: <336512@nixpkgs.nixlore.dev>
References: <336512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336512#issuecomment-2304379295
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason for this to go in staging instead of master?

It's only exposed since the split of wayland-scanner to its own derivation, and that didn't hit a staging cycle yet IIRC.
