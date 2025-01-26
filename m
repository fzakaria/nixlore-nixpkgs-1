From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: init at 1.5.0
Date: Sun, 26 Jan 2025 15:05:43 +0000
Message-ID: <370293.rc1929795985@nixpkgs.nixlore.dev>
In-Reply-To: <370293.patch.6aba218862a6@nixpkgs.nixlore.dev>
References: <370293@nixpkgs.nixlore.dev> <370293.patch.6aba218862a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370293#discussion_r1929795985
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    mkdir -p "$out/bin";
> +    chmod a+x ./out/speakeasy;
> +    cp -r ./out/* "$out";
> +    mv "$out/speakeasy" "$out/bin/"
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = { inherit (nixosTests) speakeasy-cli; };

There is no such test I could find.
