From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Wed, 10 Jan 2024 08:41:47 +0000
Message-ID: <277647.rc1447050249@nixpkgs.nixlore.dev>
In-Reply-To: <277647.patch.aa3823435c05@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.patch.aa3823435c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1447050249
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postlight-parser/package.nix b/pkgs/by-name/po/postlight-parser/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    yarnLock = "${src}/yarn.lock";
> +    hash = "sha256-Vs8bfkhEbPv33ew//HBeDnpQcyWveByHi1gUsdl2CNI=";
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/postlight/parser/blob/${src.rev}/CHANGELOG.md";
> +    description = "Extracts the bits that humans care about from any URL you give it";
> +    license = licenses.mit;

```suggestion
    homepage = "https://github.com/postlight/parser";
    license = licenses.mit;
```
