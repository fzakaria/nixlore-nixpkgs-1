From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Proxy-ns package and services.networking.proxy-ns
Date: Mon, 23 Jun 2025 02:51:41 +0000
Message-ID: <416571.c2994745041@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571#issuecomment-2994745041
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, what is your opinion on ```environment.etc```.  we can insert config file path in buildGoPackage {} point to config derivation instead of having file in /etc.
