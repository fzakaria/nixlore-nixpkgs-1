From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Tue, 23 Apr 2024 09:03:59 +0000
Message-ID: <303912.rc1575909314@nixpkgs.nixlore.dev>
In-Reply-To: <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1575909314
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/package.nix b/pkgs/by-name/li/littlenavmap/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mv littlenavmap customize data help translations plugins $out/bin/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://albar965.github.io/index.html";
> +    description = "A free open source flight planner, navigation tool, moving map, airport search and airport information system";
> +    license = licenses.asl20;

```suggestion
    license = licenses.gpl3Plus;
```
about menu says GPL3 or any later version
