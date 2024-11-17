From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Sun, 17 Nov 2024 17:34:14 +0000
Message-ID: <291451.rc1845545836@nixpkgs.nixlore.dev>
In-Reply-To: <291451.patch.3581a17928b0@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.patch.3581a17928b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1845545836
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "CAD for artists";
> +    homepage = "https://www.plasticity.xyz";
> +    # license = licenses.unfree;

You need to set a license
