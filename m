From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 05:34:46 +0000
Message-ID: <310156.rc1594986000@nixpkgs.nixlore.dev>
In-Reply-To: <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594986000
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://www.halo.run";
> +    description = "Self-hosted dynamic blogging program";
> +    maintainers = with lib.maintainers; [ yah ];
> +    license = lib.licenses.gpl3Only;
> +    platforms = [ "aarch64-linux" "x86_64-linux" ];
> +    mainProgram = "halo";

```suggestion
    mainProgram = "halo";
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
```

https://github.com/NixOS/nixpkgs/blob/1b8f21cb6152b964662fd5c79b54b3b52eb00368/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance
