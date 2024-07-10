From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cutensor: 1.7.0 -> 2.0.2.4
Date: Wed, 10 Jul 2024 19:09:20 +0000
Message-ID: <324674.rc1672811276@nixpkgs.nixlore.dev>
In-Reply-To: <324674.rc1672810290@nixpkgs.nixlore.dev>
References: <324674@nixpkgs.nixlore.dev> <324674.rc1672810290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324674#discussion_r1672811276
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.2.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.2.json

> correct md5, size, and hash for all other versions

We don't (unless by accident) use md5, but are you saying that the upstream manifests report incorrect sizes and hashes?
