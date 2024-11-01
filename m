From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-omada-exporter: initial commit of package
Date: Fri, 01 Nov 2024 11:44:10 +0000
Message-ID: <304688.rc1825730471@nixpkgs.nixlore.dev>
In-Reply-To: <304688.patch.8aa766b3e662@nixpkgs.nixlore.dev>
References: <304688@nixpkgs.nixlore.dev> <304688.patch.8aa766b3e662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304688#discussion_r1825730471
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-omada-exporter/package.nix b/pkgs/by-name/pr/prometheus-omada-exporter/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  vendorHash = "sha256-m4zc2/BVvhCuk+WWxBu283qF/kdeRZdYGv3N3zIslgU=";
> +
> +  meta = with lib; {
> +    description = "Exporter for metrics from TP-Link Omada SDN Controller";
> +    homepage = "https://github.com/charlie-haley/omada_exporter";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ crutonjohn ];

```suggestion
  meta = {
    description = "Exporter for metrics from TP-Link Omada SDN Controller";
    homepage = "https://github.com/charlie-haley/omada_exporter";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ crutonjohn ];
    mainProgram = "omada_exporter";
```
