From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versitygw: init at 1.0.8
Date: Wed, 13 Nov 2024 12:58:51 +0000
Message-ID: <355588.rc1840227569@nixpkgs.nixlore.dev>
In-Reply-To: <355588.patch.f9d6f6774557@nixpkgs.nixlore.dev>
References: <355588@nixpkgs.nixlore.dev> <355588.patch.f9d6f6774557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355588#discussion_r1840227569
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "Versity s3 gateway, a high-performance S3 translation service";
> +    homepage = "https://github.com/versity/versitygw";
> +    changelog = "https://github.com/versity/versitygw/releases/tag/v${version}";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.asl20;
```

https://github.com/versity/versitygw?tab=Apache-2.0-1-ov-file#readme
