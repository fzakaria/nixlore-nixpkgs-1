From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netgen: 6.2.2501 -> 6.2.2504
Date: Wed, 25 Jun 2025 15:53:48 +0000
Message-ID: <417423.rc2167066910@nixpkgs.nixlore.dev>
In-Reply-To: <417423.patch.ed83268acabc@nixpkgs.nixlore.dev>
References: <417423@nixpkgs.nixlore.dev> <417423.patch.ed83268acabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417423#discussion_r2167066910
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -163,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
>        mkdir -p $out/Applications/netgen.app/Contents/{MacOS,Resouces}

```suggestion
      mkdir -p $out/Applications/netgen.app/Contents/{MacOS,Resources}
```

Missed a spot :)
