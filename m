From: "zimeg" <zimeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Mon, 07 Oct 2024 15:01:25 +0000
Message-ID: <347089.rc1790397674@nixpkgs.nixlore.dev>
In-Reply-To: <347089.r2352214229@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.r2352214229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1790397674
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kamp/package.nix b/pkgs/tools/misc/kamp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoHash = "sha256-BnVV0UnXEebq1kbQvv8PkmntLK0BwrOcMxxIODpZrxc=";
> +
> +  postInstall = ''
> +    install scripts/* -Dt $out/bin
> +  '';
> +
> +  meta = {
> +    description = "Tool to control Kakoune editor from the command line.";

```suggestion
    description = "Tool to control Kakoune editor from the command line";
```

Removed the trailing period. [Reference](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes)
