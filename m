From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: init at 2.8.1
Date: Mon, 28 Oct 2024 22:33:30 +0000
Message-ID: <351582.rc1819855736@nixpkgs.nixlore.dev>
In-Reply-To: <351582.rc1818022377@nixpkgs.nixlore.dev>
References: <351582@nixpkgs.nixlore.dev> <351582.rc1818022377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351582#discussion_r1819855736
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "SkEditor is an app for editing Skript files";

I would reword app to be "Code Editor for Skript" but I just pulled that description but I guess that works for now.
