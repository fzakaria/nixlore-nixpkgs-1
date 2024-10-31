From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Thu, 31 Oct 2024 15:38:25 +0000
Message-ID: <350737.c2450195500@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#issuecomment-2450195500
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has been refactored based on the previous review, and it runs well on my Homelab. 

Additionally, if the `prometheusConfig` contain invalid fields, an error will be reported in advance when building the `checked-config`.

My personal configuration (using `BindPaths` and `SupplementaryGroups` to store data in the `/data/apps/victoriametrics` path):

https://github.com/ryan4yin/nix-config/blob/main/hosts/idols-aquamarine/monitoring/victoriametrics.nix
