From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayano: init at 0.0.10
Date: Mon, 11 Nov 2024 17:10:57 +0000
Message-ID: <335919.rc1836979089@nixpkgs.nixlore.dev>
In-Reply-To: <335919.patch.53c6ad307287@nixpkgs.nixlore.dev>
References: <335919@nixpkgs.nixlore.dev> <335919.patch.53c6ad307287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335919#discussion_r1836979089
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayano/package.nix b/pkgs/by-name/ay/ayano/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-d34Fhhk/qKsV6LDQ8VjssrH6u9lCpVE4+JLyBO7rXQA=";
> +  };
> +  vendorHash = "sha256-4X5hUc8MC3nncAt/2x3XRbcu3esVzGKHI4WesBwZfbM=";
> +
> +  meta = {
> +    description = "Follow nginx log, and find out bad guys!";
> +    homepage = "https://github.com/taoky/ayano";
> +    license = "MIT";

```suggestion
    license = lib.licenses.mit;
```
