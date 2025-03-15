From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockpass: init at 0.12.0
Date: Sat, 15 Mar 2025 11:47:18 +0000
Message-ID: <390088.rc1996793683@nixpkgs.nixlore.dev>
In-Reply-To: <390088.patch.cd882cd96006@nixpkgs.nixlore.dev>
References: <390088@nixpkgs.nixlore.dev> <390088.patch.cd882cd96006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390088#discussion_r1996793683
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockpass/package.nix b/pkgs/by-name/ro/rockpass/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [
> +    sqlite
> +  ];
> +
> +  meta = {
> +    description = "A small and ultrasecure LessPass database API server written in Rust";
> +    homepage = "https://gitlab.com/ogarcia/rockpass";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

The file [headers](https://gitlab.com/ogarcia/rockpass/-/blob/master/src/routes.rs?ref_type=heads#L4) don't mention "...any later version".
