From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stu: init at 0.4.2
Date: Sat, 25 May 2024 09:34:20 +0000
Message-ID: <314539.rc1614507411@nixpkgs.nixlore.dev>
In-Reply-To: <314539.patch.f2bcf7aa6a96@nixpkgs.nixlore.dev>
References: <314539@nixpkgs.nixlore.dev> <314539.patch.f2bcf7aa6a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314539#discussion_r1614507411
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stu/package.nix b/pkgs/by-name/st/stu/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-DFG/9bnckqLezbitceLtM3CSnKAcQcZlv39VfbkyM/w=";
> +
> +  passthru.tests.version = testers.testVersion { package = stu; };
> +
> +  meta = with lib; {
> +    description = "Terminal file explorer for S3 buckets";

```suggestion
    changelog = "https://github.com/lusingander/stu/releases/tag/v${version}";
    description = "Terminal file explorer for S3 buckets";
```
