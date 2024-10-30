From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] it-tools: init at 2024.10.22-7ca5933
Date: Wed, 30 Oct 2024 12:38:59 +0000
Message-ID: <350285.rc1822536967@nixpkgs.nixlore.dev>
In-Reply-To: <350285.rc1821619271@nixpkgs.nixlore.dev>
References: <350285@nixpkgs.nixlore.dev> <350285.rc1821619271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350285#discussion_r1822536967
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mkdir -p $out/lib
> +    cp -R ./dist/* $out/lib/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Collection of handy online tools for developers, with great UX.";

Sounds good. But make sure the description does not end with a period.
