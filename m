From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vkd3d: 1.10 -> 1.12
Date: Fri, 14 Jun 2024 18:43:18 +0000
Message-ID: <294280.rc1640217116@nixpkgs.nixlore.dev>
In-Reply-To: <294280.rc1521849418@nixpkgs.nixlore.dev>
References: <294280@nixpkgs.nixlore.dev> <294280.rc1521849418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294280#discussion_r1640217116
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "vkd3d-proton";
> +  version = "2.11.1-unstable-2024-03-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "HansKristian-Work";
> +    repo = "vkd3d-proton";
> +    rev = "ffb04fb7091f932ca95da236d63ab9a4064d6443";
> +    fetchSubmodules = true;

Splitted at https://github.com/NixOS/nixpkgs/pull/319877
