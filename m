From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gittuf: init at 0.3.0
Date: Sun, 04 Feb 2024 21:51:05 +0000
Message-ID: <285801.rc1477456461@nixpkgs.nixlore.dev>
In-Reply-To: <285801.patch.8c288360747b@nixpkgs.nixlore.dev>
References: <285801@nixpkgs.nixlore.dev> <285801.patch.8c288360747b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285801#discussion_r1477456461
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorHash = "sha256-UKhXbZXKNtMnQe7sHBOmzzXGBHuDTYeZGKnteZirskA=";
> +
> +  doCheck = false;
> +  ldflags = [ "-X github.com/gittuf/gittuf/internal/version.gitVersion=${version}" ];
> +  meta = with lib; {
> +    description = "A security layer for Git repositories";
> +    homepage = "https://gittuf.dev";

```suggestion
    homepage = "https://gittuf.dev";
    changelog = "https://github.com/gittuf/gittuf/blob/v${version}/CHANGELOG.md";
```
