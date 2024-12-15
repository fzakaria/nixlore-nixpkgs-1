From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: 10.1 -> 10.2.1, libyang: 2.1.148 -> 3.4.2
Date: Sun, 15 Dec 2024 11:51:51 +0000
Message-ID: <365164.rc1885677208@nixpkgs.nixlore.dev>
In-Reply-To: <365164.patch.bb868d767431@nixpkgs.nixlore.dev>
References: <365164@nixpkgs.nixlore.dev> <365164.patch.bb868d767431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365164#discussion_r1885677208
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
> @@ -86,23 +85,15 @@ lib.warnIf (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
> [...]
>      rev = "${finalAttrs.pname}-${finalAttrs.version}";
> -    hash = "sha256-pmFdxL8QpyXvpX2YiSOZ+KIoNaj1OOH6/qnVAWZLE9s=";
> +    hash = "sha256-X0pyV7pvFcSyrBM2c3wQyBfGoZBtTBB31zIJoyBKEsY=";
>    };
>  
> -  patches = [
> -    (fetchpatch {
> -      name = "CVE-2024-44070.patch";

This patch/commit seems not to be included in 10.2, and I don't find CVE-2024-44070 at all in upstream commit messages. I don't know much about what is upstream doing here, though.
