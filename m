From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse-auto-compressor: init
Date: Tue, 18 Feb 2025 19:51:25 +0000
Message-ID: <383168.rc1960493940@nixpkgs.nixlore.dev>
In-Reply-To: <383168.r2624874300@nixpkgs.nixlore.dev>
References: <383168@nixpkgs.nixlore.dev> <383168.r2624874300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383168#discussion_r1960493940
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-synapse-state-compress.nix b/nixos/modules/services/matrix/rust-synapse-state-compress.nix
> @@ -0,0 +1,109 @@
> +{
> +  config,
> +  lib,
> +  options,

passing options as a parameter is not necessary, the `options` attrs is a fundamental feature of the NixOS module system and it will get parsed by being imported by the module system
