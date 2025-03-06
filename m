From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.owee: 0.7 -> 0.8
Date: Thu, 06 Mar 2025 12:50:01 +0000
Message-ID: <382464.rc1983299096@nixpkgs.nixlore.dev>
In-Reply-To: <382464.patch.b23814cebd19@nixpkgs.nixlore.dev>
References: <382464@nixpkgs.nixlore.dev> <382464.patch.b23814cebd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382464#discussion_r1983299096
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/owee/default.nix b/pkgs/development/ocaml-modules/owee/default.nix
> @@ -7,11 +7,11 @@
>  buildDunePackage rec {
>    minimalOCamlVersion = "4.06";

```suggestion
  minimalOCamlVersion = "4.08";
```

https://github.com/let-def/owee/compare/v0.7...v0.8
