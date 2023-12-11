From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] seabios: 1.16.2 -> 1.16.3 (plus misc updates)
Date: Mon, 11 Dec 2023 10:54:39 +0000
Message-ID: <271008.rc1422296301@nixpkgs.nixlore.dev>
In-Reply-To: <271008.patch.76a0cbc7fdb9@nixpkgs.nixlore.dev>
References: <271008@nixpkgs.nixlore.dev> <271008.patch.76a0cbc7fdb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271008#discussion_r1422296301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    cp -v docs/* $doc/share/doc/seabios-${finalAttrs.version}/
> +    install -Dm644 out/Csm16.bin -t $out/share/seabios/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.seabios.org";

```suggestion
    homepage = "https://www.seabios.org/";
```
