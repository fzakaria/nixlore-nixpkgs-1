From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] json_c: 0.16 -> 0.17
Date: Wed, 20 Dec 2023 18:06:48 +0000
Message-ID: <268526.c1864912653@nixpkgs.nixlore.dev>
In-Reply-To: <268526@nixpkgs.nixlore.dev>
References: <268526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268526#issuecomment-1864912653
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sampled some reverse dependencies, and they all build


* [x] `nom build github:NixOS/nixpkgs/refs/pull/268526/head#json_c`
* [x] `nom build github:NixOS/nixpkgs/refs/pull/268526/head#mya`
* [x] `nom build github:NixOS/nixpkgs/refs/pull/268526/head#ttyd`
* [x] `nom build github:NixOS/nixpkgs/refs/pull/268526/head#clamav`
* [x] `nom build github:NixOS/nixpkgs/refs/pull/268526/head#drm_info`
* [x] `nom build github:NixOS/nixpkgs/refs/pull/268526/head#netifd`

LGTM
