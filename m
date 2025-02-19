From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3: init at 1.0.8
Date: Wed, 19 Feb 2025 01:31:14 +0000
Message-ID: <383201.rc1960821035@nixpkgs.nixlore.dev>
In-Reply-To: <383201.patch.213da5a54729@nixpkgs.nixlore.dev>
References: <383201@nixpkgs.nixlore.dev> <383201.patch.213da5a54729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383201#discussion_r1960821035
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3/package.nix b/pkgs/by-name/t3/t3/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ help2man ];
> +  doCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Next generation tee with colorized output streams and precise time stamping";
> +    homepage = "https://github.com/flox/t3";

```suggestion
    homepage = "https://github.com/flox/t3";
    changelog = "https://github.com/flox/t3/releases/tag/v${finalAttrs.version}";
```
