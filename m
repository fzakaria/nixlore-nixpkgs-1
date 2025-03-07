From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekstd: init at 0.2.2
Date: Fri, 07 Mar 2025 22:49:07 +0000
Message-ID: <387636.rc1985812569@nixpkgs.nixlore.dev>
In-Reply-To: <387636.rc1984267939@nixpkgs.nixlore.dev>
References: <387636@nixpkgs.nixlore.dev> <387636.rc1984267939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387636#discussion_r1985812569
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-bbl0zHxd2HYkctX029mtxDciC2tnPVTlHxYyetmtuw0=";
> +  stripAllList = [ "bin" ];
> +
> +  meta = with lib; {
> +    description = "A CLI tool that works with the zstd seekable format";
> +    homepage = "https://github.com/rorosen/zeekstd";

Thanks for the review, I added the changes
