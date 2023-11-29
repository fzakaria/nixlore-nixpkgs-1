From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Wed, 29 Nov 2023 22:27:21 +0000
Message-ID: <265354.rc1409938730@nixpkgs.nixlore.dev>
In-Reply-To: <265354.patch.97d9f6ddeb5c@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev> <265354.patch.97d9f6ddeb5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#discussion_r1409938730
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossplane-cli/package.nix b/pkgs/by-name/cr/crossplane-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/crossplane/crossplane/internal/version.version=v${version}"
> +  ];
> +
> +  subPackages = ["cmd/crank"];

```suggestion
  subPackages = [ "cmd/crank" ];
```
