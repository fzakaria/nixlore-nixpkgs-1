From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make nix.settings.system-features default mergeable again
Date: Tue, 04 Mar 2025 15:34:19 +0000
Message-ID: <383052.rc1979701275@nixpkgs.nixlore.dev>
In-Reply-To: <383052.rc1960446679@nixpkgs.nixlore.dev>
References: <383052@nixpkgs.nixlore.dev> <383052.rc1960446679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383052#discussion_r1979701275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -385,6 +387,7 @@ in
>        trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
>        trusted-users = [ "root" ];
>        substituters = mkAfter [ "https://cache.nixos.org/" ];
> +      system-features = defaultSystemFeatures;

It was already documented before?
```
  defaultText = literalExpression ''[ "nixos-test" "benchmark" "big-parallel" "kvm" "gccarch-<arch>" ]'';
```
