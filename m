From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Mar 2025 08:09:24 +0000
Message-ID: <287923.c2760504252@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2760504252
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there hasn't been any feedback on the types, I think it's safe to assume we don't need to set types for a small function that is part of this module. If I look at a module like nginx there are also functions without types defined e.g.: https://github.com/NixOS/nixpkgs/blob/cfd3dda7eb98c9bc2a24e3deeec4c554b2355c05/nixos/modules/services/web-servers/nginx/default.nix#L119. Same for the arr-stack: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/servarr/settings-options.nix

When we fix the comments made by [eclairevoyant](https://github.com/eclairevoyant) and merge https://github.com/fsnkty/nixpkgs/pull/2 I believe it's ready to merge (after a nixpkgs-review). Let's get this merged before 25.05!
