From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versatiles: init at 0.12.10
Date: Sun, 27 Oct 2024 06:02:45 +0000
Message-ID: <350343.rc1817989096@nixpkgs.nixlore.dev>
In-Reply-To: <350343.patch.caad3ec53067@nixpkgs.nixlore.dev>
References: <350343@nixpkgs.nixlore.dev> <350343.patch.caad3ec53067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350343#discussion_r1817989096
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      VersaTiles is a Rust-based project designed for processing and serving tile data efficiently.
> +      It supports multiple tile formats and offers various functionalities for handling tile data.
> +    '';
> +    homepage = "https://versatiles.org/";
> +    downloadPage = "https://github.com/versatiles-org/versatiles-rs";
> +    changelog = "https://github.com/versatiles-org/versatiles-rs/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ wilhelmines ];

```suggestion
  meta = {
    description = "VersaTiles - A toolbox for converting, checking and serving map tiles in various formats.";
    longDescription = ''
      VersaTiles is a Rust-based project designed for processing and serving tile data efficiently.
      It supports multiple tile formats and offers various functionalities for handling tile data.
    '';
    homepage = "https://versatiles.org/";
    downloadPage = "https://github.com/versatiles-org/versatiles-rs";
    changelog = "https://github.com/versatiles-org/versatiles-rs/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ wilhelmines ];
```
