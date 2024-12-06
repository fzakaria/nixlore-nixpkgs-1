From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Fri, 06 Dec 2024 08:18:12 +0000
Message-ID: <341963.rc1872795362@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1872795362
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      nixos = nixosTests.linkding;
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Self-hosted bookmark manager";
> +    homepage = "https://github.com/sissbruecker/linkding";

```suggestion
    homepage = "https://github.com/sissbruecker/linkding";
    changelog = "https://github.com/sissbruecker/linkding/blob/master/CHANGELOG.md";
```
(or use a version-specific link if you prefer)
