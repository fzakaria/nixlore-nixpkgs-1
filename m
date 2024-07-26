From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: enable CDI in docker settings
Date: Fri, 26 Jul 2024 07:51:14 +0000
Message-ID: <306337.c2252175104@nixpkgs.nixlore.dev>
In-Reply-To: <306337@nixpkgs.nixlore.dev>
References: <306337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306337#issuecomment-2252175104
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the some problem, but solution don't work for me, any idea?

As @ocharles mentions, you need Docker 25 at least. You can set `virtualisation.docker.package = pkgs.docker_25`.
