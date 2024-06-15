From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sat, 15 Jun 2024 15:55:28 +0000
Message-ID: <316731.rc1641266021@nixpkgs.nixlore.dev>
In-Reply-To: <316731.patch.38649d653654@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.patch.38649d653654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1641266021
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  passthru.tests = {
> +    simple = callPackage ./tests.nix { inherit pname version; };
> +  };
> +
> +  meta = {
> +    homepage = "https://nuvolaris.io/";
> +    description = "Nuvolaris Almighty CLI tool";

This doesn't really say anything unless you know what the tool is already. Could we write something like this instead?

```suggestion
    description = "A CLI tool for running tasks using the Nuvolaris serverless engine";
```
