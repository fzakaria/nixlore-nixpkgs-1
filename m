From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86BoxManagerX: init at 1.7.6.0-e
Date: Fri, 06 Dec 2024 11:37:22 +0000
Message-ID: <307611.rc1873136936@nixpkgs.nixlore.dev>
In-Reply-To: <307611.patch.2b0bb70db5e5@nixpkgs.nixlore.dev>
References: <307611@nixpkgs.nixlore.dev> <307611.patch.2b0bb70db5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307611#discussion_r1873136936
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_8/_86BoxManagerX/package.nix b/pkgs/by-name/_8/_86BoxManagerX/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;

.NET 6 will be removed #326335
