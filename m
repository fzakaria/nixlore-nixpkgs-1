From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Sun, 16 Feb 2025 08:34:53 +0000
Message-ID: <373576.c2661320696@nixpkgs.nixlore.dev>
In-Reply-To: <373576@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#issuecomment-2661320696
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to incorporate these changes into other *arr apps (the ones based on Sonarr such as Radarr, Lidarr, Readarr and Prowlarr)? I had made an attempt at this at my personal config and it works for me, but didn't get around to upstreaming it to NixOS:

https://github.com/alapshin/nixos-config/blob/master/modules/nixos/services/misc/servarr/app.nix

https://github.com/alapshin/nixos-config/blob/master/modules/nixos/services/misc/servarr/default.nix

If there some interest for this approach I would try and find time to upstream it.
