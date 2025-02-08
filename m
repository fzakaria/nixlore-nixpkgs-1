From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waywall: init at 0-unstable-2025-02-07
Date: Sat, 08 Feb 2025 12:02:32 +0000
Message-ID: <380318.rc1947695271@nixpkgs.nixlore.dev>
In-Reply-To: <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
References: <380318@nixpkgs.nixlore.dev> <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380318#discussion_r1947695271
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp waywall/waywall $out/bin
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
See https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
