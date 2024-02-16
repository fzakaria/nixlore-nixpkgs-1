From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Fri, 16 Feb 2024 20:16:14 +0000
Message-ID: <289322.rc1492947032@nixpkgs.nixlore.dev>
In-Reply-To: <289322.patch.09e2db488c07@nixpkgs.nixlore.dev>
References: <289322@nixpkgs.nixlore.dev> <289322.patch.09e2db488c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289322#discussion_r1492947032
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figurine/package.nix b/pkgs/by-name/fi/figurine/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = "sha256-mLdAaYkQH2RHcZft27rDW1AoFCWKiUZhh2F0DpqZELw=";
> +
> +  ldflags = [
> +      "-s"
> +      "-w"
> +      "-X main.version=${version}"
> +      "-X main.currentSha=${src.rev}"
> +  ];

```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
    "-X main.currentSha=${src.rev}"
  ];
```

Indentation is wrong.
