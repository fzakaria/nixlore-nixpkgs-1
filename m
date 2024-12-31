From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filen-cli: init at 0.0.19
Date: Tue, 31 Dec 2024 11:09:40 +0000
Message-ID: <359586.rc1900058018@nixpkgs.nixlore.dev>
In-Reply-To: <359586.patch.9adf5340022a@nixpkgs.nixlore.dev>
References: <359586@nixpkgs.nixlore.dev> <359586.patch.9adf5340022a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359586#discussion_r1900058018
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +        - Network drive mounting
> +        - Fast file management like 'ls', 'mv' and many more.
> +    '';
> +    homepage = "https://filen.io";
> +    license = licenses.agpl3Only;
> +    mainProgram = "filen-cli";
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.onahp ];

```suggestion
    maintainers = [ maintainers.onahp ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
