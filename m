From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zpix-pixel-font: init at 3.1.8
Date: Tue, 31 Oct 2023 14:27:50 +0000
Message-ID: <264255.rc1377680452@nixpkgs.nixlore.dev>
In-Reply-To: <264255.rc1376803334@nixpkgs.nixlore.dev>
References: <264255@nixpkgs.nixlore.dev> <264255.rc1376803334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264255#discussion_r1377680452
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpix-pixel-font/package.nix b/pkgs/by-name/zp/zpix-pixel-font/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A pixel font supporting multiple languages like English, Chinese and Japanese";
> +    homepage = "https://github.com/SolidZORO/zpix-pixel-font/";
> +    changelog = "https://github.com/SolidZORO/zpix-pixel-font/blob/master/CHANGELOG.md";
> +    license = licenses.unfreeRedistributable;

It will only be annoying to fetch on a ipv6-only system with no nat64. ;)
