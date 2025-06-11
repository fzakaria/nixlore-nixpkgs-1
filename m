From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrpt-reporter: init at 0.5.0
Date: Wed, 11 Jun 2025 12:26:38 +0000
Message-ID: <415483.rc2140002006@nixpkgs.nixlore.dev>
In-Reply-To: <415483.patch.2487dcbf51d8@nixpkgs.nixlore.dev>
References: <415483@nixpkgs.nixlore.dev> <415483.patch.2487dcbf51d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415483#discussion_r2140002006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsrpt-reporter/package.nix b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "tlsrpt_reporter"
> +  ];
> +
> +  meta = {
> +    description = "An application suite to receive TLSRPT datagrams and to generate and deliver TLSRPT reports";

```suggestion
    description = "Application suite to receive TLSRPT datagrams and to generate and deliver TLSRPT reports";
```
see contributing guide
