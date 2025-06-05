From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.13 -> 6.0-alpha.3
Date: Thu, 05 Jun 2025 08:15:57 +0000
Message-ID: <370839.rc2128235926@nixpkgs.nixlore.dev>
In-Reply-To: <370839.patch.30c482a0a2c6@nixpkgs.nixlore.dev>
References: <370839@nixpkgs.nixlore.dev> <370839.patch.30c482a0a2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370839#discussion_r2128235926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +  gradleUpdateScript = ''
> +    runHook preBuild
> +
> +    gradle assemble -Dos.arch=amd64
> +    gradle assemble -Dos.arch=aarch64
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
