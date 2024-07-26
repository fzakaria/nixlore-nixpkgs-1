From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Fri, 26 Jul 2024 02:06:58 +0000
Message-ID: <330049.rc1692403955@nixpkgs.nixlore.dev>
In-Reply-To: <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1692403955
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  preInstall = ''
> +    mkdir -p $out/bin
> +  '';
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
