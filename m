From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Wed, 25 Dec 2024 23:01:43 +0000
Message-ID: <368124.rc1897498465@nixpkgs.nixlore.dev>
In-Reply-To: <368124.r2522669338@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.r2522669338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1897498465
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/upcloud-cli/default.nix b/pkgs/tools/admin/upcloud-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule rec {
> +  pname = "upcloud-cli";
> +  version = "3.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "UpCloudLtd";
> +    repo = "upcloud-cli";
> +    rev = "refs/tags/v${version}";

`tag = ...`
