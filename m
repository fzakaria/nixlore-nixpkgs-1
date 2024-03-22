From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Fri, 22 Mar 2024 21:47:38 +0000
Message-ID: <298149.rc1536254672@nixpkgs.nixlore.dev>
In-Reply-To: <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1536254672
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    cp ./lib/quarkus-cli-${version}-runner.jar $out/lib
> +    cp ${launcher} $out/bin/quarkus
> +    substituteInPlace $out/bin/quarkus --replace-quiet @LIB@ $out/lib --replace @OUT@ $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "Quarkus is a Kubernetes-native Java framework tailored for GraalVM and HotSpot, crafted from best-of-breed Java libraries and standards.";

```suggestion
    description = "Quarkus is a Kubernetes-native Java framework tailored for GraalVM and HotSpot, crafted from best-of-breed Java libraries and standards";
```
