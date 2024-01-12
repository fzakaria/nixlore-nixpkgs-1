From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keep-sorted: init at 0.2.0
Date: Fri, 12 Jan 2024 18:21:46 +0000
Message-ID: <278549.rc1450789427@nixpkgs.nixlore.dev>
In-Reply-To: <278549.patch.b3a40682b173@nixpkgs.nixlore.dev>
References: <278549@nixpkgs.nixlore.dev> <278549.patch.b3a40682b173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278549#discussion_r1450789427
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ldfags = [ "-s" "-w" ];
> +
> +  checkFlags = [
> +    # Test tries to find files using git
> +    "-skip=^TestGoldens"
> +  ];
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/google/keep-sorted/releases/tag/v${version}";
```
