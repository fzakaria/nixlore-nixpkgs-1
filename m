From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.30.06 -> 6.32.00
Date: Mon, 13 May 2024 08:46:35 +0000
Message-ID: <310309.rc1598100380@nixpkgs.nixlore.dev>
In-Reply-To: <310309.patch.86646f4d52e6@nixpkgs.nixlore.dev>
References: <310309@nixpkgs.nixlore.dev> <310309.patch.86646f4d52e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310309#discussion_r1598100380
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -58,15 +57,19 @@
> [...]
> -    url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
> -    hash = "sha256-MA237RtnjtL7ljXKZ1khoZRcfCED2oQAM7STCR9VcAw=";
> +  # src = fetchurl {
> +  #   url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
> +  #   hash = "sha256-MA237RtnjtL7ljXKZ1khoZRcfCED2oQAM7STCR9VcAw=
> +  src = fetchgit {
> +    url = "https://github.com/root-project/root";
> +    rev = "refs/tags/v6-32-00-rc1";

Marked as draft until the new upstream version is released
