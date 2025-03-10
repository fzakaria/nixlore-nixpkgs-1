From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airbyte: init at 0.50.50
Date: Mon, 10 Mar 2025 08:37:33 +0000
Message-ID: <282806.rc1986825347@nixpkgs.nixlore.dev>
In-Reply-To: <282806.patch.a8711733446d@nixpkgs.nixlore.dev>
References: <282806@nixpkgs.nixlore.dev> <282806.patch.a8711733446d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282806#discussion_r1986825347
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airbyte/package.nix b/pkgs/by-name/ai/airbyte/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    cp -v ${flags} $out/flags.yml
> +    mkdir -p temporal/dynamicconfig
> +    cp -v ${temporal-yaml} $out/temporal/dynamicconfig/development.yaml
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://airbyte.com/";
> +    description = "Simple & extensible open-source data integration.";

```suggestion
    description = "Simple and extensible open-source data integration platform";
```
