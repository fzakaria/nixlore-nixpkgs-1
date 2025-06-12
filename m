From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazynpm: init at 0.1.4
Date: Thu, 12 Jun 2025 23:04:48 +0000
Message-ID: <416160.rc2143792880@nixpkgs.nixlore.dev>
In-Reply-To: <416160.patch.ec274619509d@nixpkgs.nixlore.dev>
References: <416160@nixpkgs.nixlore.dev> <416160.patch.ec274619509d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416160#discussion_r2143792880
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazynpm/package.nix b/pkgs/by-name/la/lazynpm/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.rev}"

```suggestion
    "-X=main.commit=${finalAttrs.src.rev}"
```
