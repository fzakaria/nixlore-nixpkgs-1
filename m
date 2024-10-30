From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mecab-ko: init @ 0.9.2
Date: Wed, 30 Oct 2024 10:41:47 +0000
Message-ID: <340456.rc1822344822@nixpkgs.nixlore.dev>
In-Reply-To: <340456.patch.9c0006b4e098@nixpkgs.nixlore.dev>
References: <340456@nixpkgs.nixlore.dev> <340456.patch.9c0006b4e098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340456#discussion_r1822344822
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mecab-ko-dic/package.nix b/pkgs/by-name/me/mecab-ko-dic/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Dictionary files for Mecab-ko (a morphological analyis system)";
> +    homepage = "https://bitbucket.org/eunjeon/mecab-ko-dic";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ samdroid-apps ];
> +  };

```suggestion
  meta = {
    description = "Dictionary files for Mecab-ko (a morphological analyis system)";
    homepage = "https://bitbucket.org/eunjeon/mecab-ko-dic";
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ samdroid-apps ];
  };
```
