From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Wed, 10 Jan 2024 09:24:27 +0000
Message-ID: <277647.rc1447101047@nixpkgs.nixlore.dev>
In-Reply-To: <277647.rc1447050249@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.rc1447050249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1447101047
X-GitHub-Login: viraptor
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

That's filled in automatically:
```
nix-repl> pkgs.postlight-parser.meta.homepage
"https://reader.postlight.com"
```
