From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hatsu: init at 0.2.0
Date: Sun, 16 Jun 2024 03:33:14 +0000
Message-ID: <320173.rc1641602741@nixpkgs.nixlore.dev>
In-Reply-To: <320173.patch.0e2fd045d1e5@nixpkgs.nixlore.dev>
References: <320173@nixpkgs.nixlore.dev> <320173.patch.0e2fd045d1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320173#discussion_r1641602741
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsu/package.nix b/pkgs/by-name/ha/hatsu/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  env = { OPENSSL_NO_VENDOR = true; };
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +    ignoredVersions = "beta";
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue: #292468
