From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] decent-sampler: init at 1.9.4
Date: Fri, 15 Dec 2023 12:26:35 +0000
Message-ID: <273059.rc1427920699@nixpkgs.nixlore.dev>
In-Reply-To: <273059.r1783834502@nixpkgs.nixlore.dev>
References: <273059@nixpkgs.nixlore.dev> <273059.r1783834502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273059#discussion_r1427920699
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      install -m755 "DecentSampler" "$out/bin/decent-sampler"
> +    '';
> +
> +  };
> +
> +  libs = with xorg; [

```suggestion
  libs = [
```
