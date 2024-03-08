From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_reproxy:_1.0.0_=E2=86=92_1.1.1?=
Date: Fri, 08 Mar 2024 14:52:02 +0000
Message-ID: <285865.rc1517819230@nixpkgs.nixlore.dev>
In-Reply-To: <285865.patch.0ac49e81be86@nixpkgs.nixlore.dev>
References: <285865@nixpkgs.nixlore.dev> <285865.patch.0ac49e81be86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285865#discussion_r1517819230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/{app,reproxy}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple edge server / reverse proxy";
> +    homepage = "https://reproxy.io/";

```suggestion
    homepage = "https://reproxy.io/";
    changelog = "https://github.com/umputun/reproxy/releases/tag/${src.rev}"
```
