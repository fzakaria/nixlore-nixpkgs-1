From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] superhtml: init at 0.5.0
Date: Sun, 29 Sep 2024 13:19:35 +0000
Message-ID: <343878.rc1780044226@nixpkgs.nixlore.dev>
In-Reply-To: <343878.patch.65dfda6a351c@nixpkgs.nixlore.dev>
References: <343878@nixpkgs.nixlore.dev> <343878.patch.65dfda6a351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343878#discussion_r1780044226
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superhtml/package.nix b/pkgs/by-name/su/superhtml/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "HTML Language Server and Templating Language Library";
> +    homepage = "https://github.com/kristoff-it/superhtml";
> +    license = lib.licenses.mit;
> +    mainProgram = "superhtml";
> +    maintainers = with lib.maintainers; [ petertriho ];

```suggestion
    maintainers = with lib.maintainers; [ petertriho ];
    platforms = lib.platforms.unix;
```

`meta.platforms` is not set: https://github.com/NixOS/nixpkgs/tree/master/pkgs#new-packages
