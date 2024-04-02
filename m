From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Tue, 02 Apr 2024 09:49:53 +0000
Message-ID: <300917.rc1547522880@nixpkgs.nixlore.dev>
In-Reply-To: <300917.patch.96659af19707@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.patch.96659af19707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1547522880
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  google-fonts,
> +  api_url ? "http://127.0.0.1:3000",
> +  frontend_url ? "crab.fit",
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "crabfit-frontend";
> +  version = "unstable-2023-08-02";

```suggestion
  version = "0-unstable-2023-08-02";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
