From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inotify-info: init at unstable-2024-01-05
Date: Mon, 05 Feb 2024 21:57:40 +0000
Message-ID: <286538.rc1478952452@nixpkgs.nixlore.dev>
In-Reply-To: <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
References: <286538@nixpkgs.nixlore.dev> <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286538#discussion_r1478952452
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "inotify-info";
> +  version = "unstable-2024-01-06";
> +
> +  src = fetchFromGitHub {
> +    owner = "mikesart";
> +    repo = pname;

pname is not connected with repo, it should not be used this way and can create breakages down the line.
