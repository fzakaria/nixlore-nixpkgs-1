From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versatiles: init at 0.12.10
Date: Sun, 27 Oct 2024 06:03:34 +0000
Message-ID: <350343.rc1817989159@nixpkgs.nixlore.dev>
In-Reply-To: <350343.patch.caad3ec53067@nixpkgs.nixlore.dev>
References: <350343@nixpkgs.nixlore.dev> <350343.patch.caad3ec53067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350343#discussion_r1817989159
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "--skip tools::serve::tests::test_remote"
> +    "--skip utils::io::data_reader_http"
> +    "--skip utils::io::data_reader_http::tests::read_range_git"
> +    "--skip utils::io::data_reader_http::tests::read_range_googleapis"
> +  ];
> +
> +  meta = with lib; {
> +    description = "VersaTiles - A toolbox for converting, checking and serving map tiles in various formats.";

```suggestion
    description = "Toolbox for converting, checking and serving map tiles in various formats.";
```
