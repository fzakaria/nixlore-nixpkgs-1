From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stackblur-go: init at 1.1.0
Date: Thu, 14 Nov 2024 17:53:47 +0000
Message-ID: <309117.rc1842663015@nixpkgs.nixlore.dev>
In-Reply-To: <309117.patch.c824630f080e@nixpkgs.nixlore.dev>
References: <309117@nixpkgs.nixlore.dev> <309117.patch.c824630f080e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309117#discussion_r1842663015
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackblur-go/package.nix b/pkgs/by-name/st/stackblur-go/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/stackblur
> +  '';
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = {
> +    description = "A fast, almost Gaussian Blur implementation in Go";

```suggestion
    description = "Fast, almost Gaussian Blur implementation in Go";
```
