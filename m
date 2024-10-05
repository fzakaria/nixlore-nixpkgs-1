From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.1
Date: Sat, 05 Oct 2024 17:30:11 +0000
Message-ID: <318292.rc1788650275@nixpkgs.nixlore.dev>
In-Reply-To: <318292.patch.e15413b64097@nixpkgs.nixlore.dev>
References: <318292@nixpkgs.nixlore.dev> <318292.patch.e15413b64097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318292#discussion_r1788650275
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "flytectl";
> +  version = "0.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "flyteorg";
> +    repo = "flytectl";
> +    rev = "flytectl/${version}";

You missed a `v` here so the download url isn't correct?
