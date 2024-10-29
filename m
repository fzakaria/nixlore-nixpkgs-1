From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: init at 0.7.0
Date: Tue, 29 Oct 2024 17:22:34 +0000
Message-ID: <351974.rc1821266355@nixpkgs.nixlore.dev>
In-Reply-To: <351974.patch.d8aa5f4178aa@nixpkgs.nixlore.dev>
References: <351974@nixpkgs.nixlore.dev> <351974.patch.d8aa5f4178aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351974#discussion_r1821266355
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  protobuf,
> +}:

```suggestion
  versionCheckHook,
}:
```

Just an optional enhancement:
https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook

Tested locally:
> Executing versionCheckPhase
Successfully managed to find version 0.7.0 in the output of the command /nix/store/y0bakmf7z10v4ddxmrfl6dvcn620v737-clash-rs-0.7.0/bin/clash-rs --version
clash-rs 0.7.0
Finished versionCheckPhase
