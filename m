From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: does not default to Wayland on NixOS despite NIXOS_OZONE_WL flag
Date: Thu, 31 Oct 2024 20:07:13 +0000
Message-ID: <352459.c2450723414@nixpkgs.nixlore.dev>
In-Reply-To: <352459@nixpkgs.nixlore.dev>
References: <352459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352459#issuecomment-2450723414
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package simply doesn't have the NixOS-specific wrapping applied that makes the env var work in other packages. This is expected behaviour but support for `NIXOS_OZONE_WL` could be added.
