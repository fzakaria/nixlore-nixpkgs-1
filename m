From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: enable xdg.portal by default + use lib.mkDefault for enableWlrPortal
Date: Thu, 13 Jun 2024 19:35:52 +0000
Message-ID: <318759.c2166628136@nixpkgs.nixlore.dev>
In-Reply-To: <318759@nixpkgs.nixlore.dev>
References: <318759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318759#issuecomment-2166628136
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also set `enableWlrPortal` to `lib.mkDefault false;`? That would fix https://github.com/NixOS/nixpkgs/issues/319630.
