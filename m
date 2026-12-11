From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.rccl: build with MSCCL++
Date: Fri, 11 Dec 2026 13:33:46 +0000
Message-ID: <600067.rc4888398942@nixpkgs.nixlore.dev>
In-Reply-To: <600067.patch.9d1478d76cb0@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev> <600067.patch.9d1478d76cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067#discussion_r4888398942
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211133346.-VhJhoNtSbgx3C05OVlp2Njv_nc5Fu0rKlGkDvDvxzQ@z>

> diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix

Have a go building with this enabled. The sanitizer flags may interfere with compilation. For /10 I dropped `useUbsan` side to allow things to compile.
