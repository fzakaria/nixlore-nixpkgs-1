From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libacars: init at 2.2.0
Date: Mon, 28 Apr 2025 06:57:55 +0000
Message-ID: <402348.rc2063007511@nixpkgs.nixlore.dev>
In-Reply-To: <402348.patch.62a10d9cbeb1@nixpkgs.nixlore.dev>
References: <402348@nixpkgs.nixlore.dev> <402348.patch.62a10d9cbeb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402348#discussion_r2063007511
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libacars/package.nix b/pkgs/by-name/li/libacars/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/szpajder/libacars";
> +    description = ''
> +      Library for decoding ACARS message contents
> +    '';

```suggestion
    description = "Aircraft Communications Addressing and Reporting System (ACARS) message decoder";
```
