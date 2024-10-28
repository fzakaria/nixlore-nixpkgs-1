From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hola-proxy: init at 1.13.3
Date: Mon, 28 Oct 2024 22:08:38 +0000
Message-ID: <335843.rc1819835276@nixpkgs.nixlore.dev>
In-Reply-To: <335843.patch.428610e91c1a@nixpkgs.nixlore.dev>
References: <335843@nixpkgs.nixlore.dev> <335843.patch.428610e91c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335843#discussion_r1819835276
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hola-proxy/package.nix b/pkgs/by-name/ho/hola-proxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Standalone client for proxies of Hola VPN";

```suggestion
    description = "Standalone Hola VPN client";
```
