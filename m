From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PCBox: init at r14275.86b6d80
Date: Tue, 28 May 2024 06:42:25 +0000
Message-ID: <315257.rc1616677273@nixpkgs.nixlore.dev>
In-Reply-To: <315257.patch.f8657eb70bb9@nixpkgs.nixlore.dev>
References: <315257@nixpkgs.nixlore.dev> <315257.patch.f8657eb70bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315257#discussion_r1616677273
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcbox/default.nix b/pkgs/applications/emulators/pcbox/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  enableVncRenderer ? false,
> +  unfreeEnableDiscord ? false,
> +  unfreeEnableRoms ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "PCBox";
> +  version = "r14275.86b6d80";

Please follow naming conventions for unstable packages

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

```suggestion
  version = "0-unstable-2024-05-25";
```
