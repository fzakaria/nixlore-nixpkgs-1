From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Sun, 07 Apr 2024 12:16:37 +0000
Message-ID: <301780.rc1554956210@nixpkgs.nixlore.dev>
In-Reply-To: <301780.patch.9e43c8b1bcce@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev> <301780.patch.9e43c8b1bcce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#discussion_r1554956210
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

> I struggle with this approach, stdenv is to conservative. All modern CPUs have AVX. Without AVX enable, localai performance drop dramatically.

👍🏻 can just use it to relax the avx512 flag which now defaults to `false`
