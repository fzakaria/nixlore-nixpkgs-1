From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: always set --print-errorlogs
Date: Tue, 14 May 2024 12:46:21 +0000
Message-ID: <311644.c2110138366@nixpkgs.nixlore.dev>
In-Reply-To: <311644@nixpkgs.nixlore.dev>
References: <311644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311644#issuecomment-2110138366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the following meson check phases could also be easily converted

- https://github.com/NixOS/nixpkgs/blob/62176f4b103044577825fb1ab3935abad303d49d/pkgs/development/python-modules/gst-python/default.nix#L58
- https://github.com/NixOS/nixpkgs/blob/62176f4b103044577825fb1ab3935abad303d49d/pkgs/development/libraries/glib/default.nix#L275
- https://github.com/NixOS/nixpkgs/blob/62176f4b103044577825fb1ab3935abad303d49d/pkgs/development/interpreters/emilua/default.nix#L105
- https://github.com/NixOS/nixpkgs/blob/62176f4b103044577825fb1ab3935abad303d49d/pkgs/servers/dns/knot-resolver/default.nix#L95
- https://github.com/NixOS/nixpkgs/blob/62176f4b103044577825fb1ab3935abad303d49d/pkgs/applications/editors/setzer/default.nix#L67
