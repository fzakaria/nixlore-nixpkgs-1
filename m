From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Thu, 30 Jan 2025 20:49:36 +0000
Message-ID: <366872.rc1936260041@nixpkgs.nixlore.dev>
In-Reply-To: <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev> <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#discussion_r1936260041
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Simple, yet feature-rich web server written in Go";
> +    homepage = "https://goshs.de";

```suggestion
    homepage = "https://goshs.de";
    changelog = "https://github.com/patrickhener/goshs/releases/tag/v${version}";
```
