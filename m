From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssg: init at 0-unstable-2024-11-23
Date: Fri, 10 Jan 2025 06:02:30 +0000
Message-ID: <358312.rc1909870049@nixpkgs.nixlore.dev>
In-Reply-To: <358312.rc1909867836@nixpkgs.nixlore.dev>
References: <358312@nixpkgs.nixlore.dev> <358312.rc1909867836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358312#discussion_r1909870049
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule {
> +  pname = "gssg";
> +  version = "0-unstable-2024-11-23";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~gsthnz";
> +    repo = "gssg";
> +    rev = "a842c013b9fa044b720b32ee015fedcde3f24ab1";

Packaged it a couple months back, will update to latest commit
