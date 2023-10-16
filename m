From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusc-sh: init at 1.0.2
Date: Mon, 16 Oct 2023 16:18:35 +0000
Message-ID: <261434.rc1360923292@nixpkgs.nixlore.dev>
In-Reply-To: <261434@nixpkgs.nixlore.dev>
References: <261434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261434#discussion_r1360923292
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/tusc-sh/default.nix b/pkgs/applications/networking/tusc-sh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p $out/bin
> +    cp tusc.sh $out/bin/tusc
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tus 1.0.0 client protocol implementation for bash. Resumable large file upload to Tus sever from terminal using bash script";

```suggestion
    description = "Tus 1.0.0 client protocol implementation for bash";
```
