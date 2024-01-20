From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirula: 1.0.0 -> unstable-2023-09-02
Date: Sat, 20 Jan 2024 03:05:47 +0000
Message-ID: <281963.rc1460161035@nixpkgs.nixlore.dev>
In-Reply-To: <281963.rc1460115100@nixpkgs.nixlore.dev>
References: <281963@nixpkgs.nixlore.dev> <281963.rc1460115100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281963#discussion_r1460161035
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

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

so  that makes it `1.0.1-unstable-2023-09-02` -- `0-unstable...` is only when there exists no previous version.
there is a version bump in the commits from v1.0.0 to the current rev.
https://github.com/DorianRudolph/sirula/compare/v1.0.0...b15efe85ef1fe50849a33e5919d53d05f4f66090
