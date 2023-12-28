From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skimpdf: init at 1.7.2
Date: Thu, 28 Dec 2023 17:27:14 +0000
Message-ID: <277052.rc1437797406@nixpkgs.nixlore.dev>
In-Reply-To: <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
References: <277052@nixpkgs.nixlore.dev> <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277052#discussion_r1437797406
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Skim is a PDF reader and note-taker for OS X";
> +    homepage = "https://skim-app.sourceforge.io/";
> +    license = licenses.bsd0;
> +    mainProgram = "Skim.app";
> +    maintainers = with maintainers; [ YvesStraten ];
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];

```suggestion
    platforms = platforms.darwin;
```

This corresponds to `[ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ]`.
