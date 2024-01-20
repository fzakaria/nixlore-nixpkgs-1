From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirula: 1.0.0 -> unstable-2023-09-02
Date: Sat, 20 Jan 2024 03:10:51 +0000
Message-ID: <281963.rc1460162599@nixpkgs.nixlore.dev>
In-Reply-To: <281963.rc1460115100@nixpkgs.nixlore.dev>
References: <281963@nixpkgs.nixlore.dev> <281963.rc1460115100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281963#discussion_r1460162599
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

> Ah, I was a bit quick. Yes, almost. I think it should be `1.0.0-unstable-2023-09-02`, since the current version is `1.0.0`

note that there is a version bump to 1.0.1 along with the update, though the git tag was not updated.

https://github.com/DorianRudolph/sirula/compare/v1.0.0...b15efe85ef1fe50849a33e5919d53d05f4f66090

or maybe in am misreading the diff
