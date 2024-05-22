From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-frr-exporter: init prometheus exporter module
Date: Wed, 22 May 2024 12:12:29 +0000
Message-ID: <313651.c2124641776@nixpkgs.nixlore.dev>
In-Reply-To: <313651@nixpkgs.nixlore.dev>
References: <313651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313651#issuecomment-2124641776
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quiet sure how to test this properly. I tried to rename the prometheus service in a local copy of [`prometheus/exporters.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/exporters.nix), but I can't get it working.
