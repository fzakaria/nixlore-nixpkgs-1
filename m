From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirula: 1.0.0 -> unstable-2023-09-02
Date: Sat, 20 Jan 2024 03:17:02 +0000
Message-ID: <281963.rc1460164703@nixpkgs.nixlore.dev>
In-Reply-To: <281963.rc1460115100@nixpkgs.nixlore.dev>
References: <281963@nixpkgs.nixlore.dev> <281963.rc1460115100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281963#discussion_r1460164703
X-GitHub-Login: h7x4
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

https://github.com/DorianRudolph/sirula/commit/70b5ce1936c819f4e5c8674e90145e5e7badcfa8 doesn't really say much
