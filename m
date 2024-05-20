From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: init at 0.2.9
Date: Mon, 20 May 2024 01:43:55 +0000
Message-ID: <312972.rc1606159007@nixpkgs.nixlore.dev>
In-Reply-To: <312972.patch.554314fea549@nixpkgs.nixlore.dev>
References: <312972@nixpkgs.nixlore.dev> <312972.patch.554314fea549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312972#discussion_r1606159007
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  RUSTC_BOOTSTRAP = true;
> +
> +  nativeBuildInputs = [ hvm ];
> +
> +  meta = with lib; {
> +    description =
> +      "Bend is a massively parallel, high-level programming language.";

```suggestion
      "Bend is a massively parallel, high-level programming language";
```

From [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/baf54cdc1df81f72081e35e82a17fc01bd605aa2/pkgs/README.md?plain=1#L372):

* `meta.description` must: 
  * Not end with a period (or any punctuation for that matter).
