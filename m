From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirula: 1.0.0 -> unstable-2023-09-02
Date: Sat, 20 Jan 2024 03:26:46 +0000
Message-ID: <281963.rc1460166413@nixpkgs.nixlore.dev>
In-Reply-To: <281963.rc1460115100@nixpkgs.nixlore.dev>
References: <281963@nixpkgs.nixlore.dev> <281963.rc1460115100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281963#discussion_r1460166413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sirula/default.nix b/pkgs/tools/wayland/sirula/default.nix
> @@ -8,18 +9,27 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "sirula";
> -  version = "1.0.0";
> +  version = "unstable-2023-09-02";

looking at the commit for tag v1.0.0
https://github.com/DorianRudolph/sirula/commit/24c715197a0deefe9c6b769706c3aca16eeb5f16
shows the version bump in cargo.toml from 0.0.1 -> 1.0.0

my guess is 1.0.1 but am fine with either as the tag suggests 1.0.0
