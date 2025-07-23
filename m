From: "zzzealed" <zzzealed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 23 Jul 2025 11:14:28 +0000
Message-ID: <416148.c3107132204@nixpkgs.nixlore.dev>
In-Reply-To: <416148@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#issuecomment-3107132204
X-GitHub-Login: zzzealed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but I think it's just as popular to run on your own hardware.
[Pangolin's README](https://github.com/fosrl/pangolin#fully-self-hosted) says:
> Host the full application on your own server or on the cloud with a VPS.

So it probably makes sense to assume not everyone will use it on a VPS and *could* have an existing Traefik instance, imo.
