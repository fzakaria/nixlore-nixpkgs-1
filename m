From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modem-manager-gui: house keeping; switch to `finalAttrs` pattern
Date: Thu, 21 Dec 2023 04:47:28 +0000
Message-ID: <275748.rc1433491564@nixpkgs.nixlore.dev>
In-Reply-To: <275748.patch.8c844e6964bb@nixpkgs.nixlore.dev>
References: <275748@nixpkgs.nixlore.dev> <275748.patch.8c844e6964bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275748#discussion_r1433491564
X-GitHub-Login: kirillrdy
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

is this one not changed because hash is not in SRI format ?
