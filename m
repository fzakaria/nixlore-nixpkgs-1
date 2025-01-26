From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xan: init at 0.42.0
Date: Sun, 26 Jan 2025 22:46:12 +0000
Message-ID: <375564.rc1929887354@nixpkgs.nixlore.dev>
In-Reply-To: <375564.patch.d3f0bc0c62df@nixpkgs.nixlore.dev>
References: <375564@nixpkgs.nixlore.dev> <375564.patch.d3f0bc0c62df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375564#discussion_r1929887354
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xan/package.nix b/pkgs/by-name/xa/xan/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "The CSV magician";
> +    homepage = "https://github.com/medialab/xan";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ NotAShelf ];
> +    mainProgram = "xsv";

```suggestion
    mainProgram = "xan";
```
