From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazynpm: init at 0.1.4
Date: Thu, 12 Jun 2025 14:37:33 +0000
Message-ID: <416160.rc2142949044@nixpkgs.nixlore.dev>
In-Reply-To: <416160.patch.ec274619509d@nixpkgs.nixlore.dev>
References: <416160@nixpkgs.nixlore.dev> <416160.patch.ec274619509d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416160#discussion_r2142949044
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazynpm/package.nix b/pkgs/by-name/la/lazynpm/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.rev}"
> +    "-X=main.date=1970-01-01T00:00:00Z"
> +    "-X=main.buildSource=binaryRelease"

```suggestion
    "-X=main.buildSource=nixpkgs"
```

Would probably be better?
