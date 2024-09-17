From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msecli: init at 10.01.012024.00
Date: Tue, 17 Sep 2024 17:07:09 +0000
Message-ID: <328352.rc1763593130@nixpkgs.nixlore.dev>
In-Reply-To: <328352.rc1760355181@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev> <328352.rc1760355181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352#discussion_r1763593130
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +}:
> +
> +let
> +  pname = "msecli";
> +  version = "10.01.012024.00";
> +
> +  src = fetchurl {
> +    url = "https://www.micron.com/content/dam/micron/global/public/products/software/storage-executive-software/msecli/msecli-linux.run";

Have changed the URL and contacted Micron. Not holding out much hope for a response but you never know.
