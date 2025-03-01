From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns-cloudflare: init at 0.0.9
Date: Sat, 01 Mar 2025 20:22:55 +0000
Message-ID: <383034.rc1976485818@nixpkgs.nixlore.dev>
In-Reply-To: <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
References: <383034@nixpkgs.nixlore.dev> <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383034#discussion_r1976485818
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytestCheckHook
> +    requests-mock
> +  ];
> +
> +  meta = {
> +    description = "Cloudflare API provider for octoDNS";
> +    homepage = "https://github.com/octodns/octodns-cloudflare/";
> +    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/octodns/octodns-cloudflare/blob/v${version}/CHANGELOG.md";
```
