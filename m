From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clprover: move to by-name, windows and aarch compatability
Date: Fri, 01 Nov 2024 11:09:04 +0000
Message-ID: <345647.rc1825706686@nixpkgs.nixlore.dev>
In-Reply-To: <345647.patch.5f735946bebf@nixpkgs.nixlore.dev>
References: <345647@nixpkgs.nixlore.dev> <345647.patch.5f735946bebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345647#discussion_r1825706686
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clprover/package.nix b/pkgs/by-name/cl/clprover/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mkdir -p $out/share/${pname}
> +    cp -r examples $out/share/${pname}/examples
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "An ordered resolution based theorem prover for Coalition Logic.";

```suggestion
    description = "Ordered resolution based theorem prover for Coalition Logic";
```
