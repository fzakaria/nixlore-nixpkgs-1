From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 23:20:53 +0000
Message-ID: <332586.rc1704715780@nixpkgs.nixlore.dev>
In-Reply-To: <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704715780
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    install -Dm 755 smc -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Apple SMC (System Management Controller) API fuzzer";
> +    homepage = "https://github.com/theopolis/smc-fuzzer";

```suggestion
    homepage = "https://github.com/theopolis/smc-fuzzer";
    license = lib.licenses.gpl2Plus;
```
https://github.com/theopolis/smc-fuzzer/blob/ed60c4efeddea8a9778a976c49c650eee3840eac/smc.h#L1-L19
