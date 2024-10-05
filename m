From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktor-cli: init at 0.2.1
Date: Sat, 05 Oct 2024 10:17:09 +0000
Message-ID: <346007.rc1788554236@nixpkgs.nixlore.dev>
In-Reply-To: <346007.patch.5aeaf5919abf@nixpkgs.nixlore.dev>
References: <346007@nixpkgs.nixlore.dev> <346007.patch.5aeaf5919abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346007#discussion_r1788554236
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-rIXyLqXEfbw0YR8+0N5XyntsB8H0D5DvJTneatuC48s=";
> +  };
> +
> +  subPackages = "cmd/ktor";
> +
> +  vendorHash = "sha256-gu/tuQPScSN0qsNd3fz/tz1ck6OGj/lupnNd/xLJxmk=";
> +
> +  ldflags = [ "-X main.Version=${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
```
