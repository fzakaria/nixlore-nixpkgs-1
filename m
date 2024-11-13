From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versitygw: init at 1.0.8
Date: Wed, 13 Nov 2024 15:13:51 +0000
Message-ID: <355588.rc1840550244@nixpkgs.nixlore.dev>
In-Reply-To: <355588.patch.f9d6f6774557@nixpkgs.nixlore.dev>
References: <355588@nixpkgs.nixlore.dev> <355588.patch.f9d6f6774557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355588#discussion_r1840550244
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeInputChecks = [
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "Versity s3 gateway, a high-performance S3 translation service";

```suggestion
    description = "Versity S3 gateway, a high-performance S3 translation service";
```
