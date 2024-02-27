From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adr-tools: init
Date: Tue, 27 Feb 2024 16:38:44 +0000
Message-ID: <287479.rc1504589153@nixpkgs.nixlore.dev>
In-Reply-To: <287479.patch.ae6f51f10c97@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev> <287479.patch.ae6f51f10c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479#discussion_r1504589153
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    mkdir -p $out/
> +    cp -r ./* $out/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/npryce/${pname}";
> +    description = "CLI tool for working with Architecture Decision Records";
> +    license = licenses.cc-by-40;

On the repo, it's GPLv3: https://github.com/npryce/adr-tools?tab=License-1-ov-file. The content that it generates is under cc-by-40
```suggestion
    license = licenses.gpl3;
```
