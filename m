From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modem-manager-gui: house keeping; switch to `finalAttrs` pattern
Date: Thu, 21 Dec 2023 04:59:34 +0000
Message-ID: <275748.rc1433502298@nixpkgs.nixlore.dev>
In-Reply-To: <275748.rc1433491564@nixpkgs.nixlore.dev>
References: <275748@nixpkgs.nixlore.dev> <275748.rc1433491564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275748#discussion_r1433502298
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -15,15 +15,15 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "salsa.debian.org";
>      owner = "debian";
>      repo = "modem-manager-gui";
> -    rev = "upstream%2F${version}";
> +    rev = "upstream%2F${finalAttrs.version}";
>      sha256 = "1pjx4rbsxa7gcs628yjkwb0zqrm5xq8pkmp0cfk4flfk1ryflmgr";

Missed it when changing the others, fixed it in https://github.com/NixOS/nixpkgs/pull/275748/commits/eff4440d59de63e8c774ad7f01961ed1baec4f3a
