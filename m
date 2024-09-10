From: "callumio" <callumio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrift-ls: change binary name to mimic upstream
Date: Tue, 10 Sep 2024 11:25:19 +0000
Message-ID: <340976.rc1751768593@nixpkgs.nixlore.dev>
In-Reply-To: <340976.patch.3a238a1f8bb7@nixpkgs.nixlore.dev>
References: <340976@nixpkgs.nixlore.dev> <340976.patch.3a238a1f8bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340976#discussion_r1751768593
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
> @@ -26,7 +30,10 @@ buildGoModule rec {
> [...]
>      homepage = "https://github.com/joyme123/thrift-ls";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ callumio ];
> +    maintainers = with lib.maintainers; [
> +      callumio
> +      hughmandalidis
> +    ];
>      mainProgram = "thrift-ls";

```suggestion
    mainProgram = "thriftls";
```
