From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 18:00:57 +0000
Message-ID: <394621.rc2596483050@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596483050
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "--omit=dev"
> +  ];
> +
> +  passthru.tests = {
> +    spliit = nixosTests.spliit;
> +  };
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/spliit-app/spliit/releases/tag/${src.tag}";
```
