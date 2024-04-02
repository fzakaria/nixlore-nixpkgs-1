From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Tue, 02 Apr 2024 09:50:19 +0000
Message-ID: <300917.rc1547523424@nixpkgs.nixlore.dev>
In-Reply-To: <300917.patch.96659af19707@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.patch.96659af19707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1547523424
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-api/package.nix b/pkgs/by-name/cr/crabfit-api/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  stdenv,
> +  darwin,
> +  adaptor ? "sql",
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "crabfit-api";
> +  version = "unstable-2023-08-02";

```suggestion
  version = "0-unstable-2023-08-02";
```
