From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fjo: init at 0.3.5
Date: Sun, 07 Apr 2024 19:38:38 +0000
Message-ID: <285250.rc1555048804@nixpkgs.nixlore.dev>
In-Reply-To: <285250.patch.dfb2be18eda3@nixpkgs.nixlore.dev>
References: <285250@nixpkgs.nixlore.dev> <285250.patch.dfb2be18eda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285250#discussion_r1555048804
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fj/fjo/package.nix b/pkgs/by-name/fj/fjo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = src.meta // {
> +    description = "CLI Tool for Codeberg similar to gh and glab";
> +    homepage = "https://codeberg.org/VoiDD/fjo";
> +    license = lib.licenses.agpl3;

ofborg eval is grumpy, seems like the deprecation finally happened

```suggestion
    license = lib.licenses.agpl3Only;
```
