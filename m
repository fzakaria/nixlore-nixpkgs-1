From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 15:41:58 +0000
Message-ID: <341963.rc1938520557@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1938520557
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Self-hosted bookmark manager";
> +    homepage = "https://github.com/sissbruecker/linkding";
> +    changelog = "https://github.com/sissbruecker/linkding/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/sissbruecker/linkding/blob/v${version}/CHANGELOG.md";
```
