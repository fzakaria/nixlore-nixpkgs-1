From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: init at 0-unstable-2023-02-21
Date: Mon, 20 May 2024 03:08:26 +0000
Message-ID: <299208.rc1606195245@nixpkgs.nixlore.dev>
In-Reply-To: <299208.patch.f8bfc24b5960@nixpkgs.nixlore.dev>
References: <299208@nixpkgs.nixlore.dev> <299208.patch.f8bfc24b5960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299208#discussion_r1606195245
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clight-gui/package.nix b/pkgs/by-name/cl/clight-gui/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, libsForQt5
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "clight-gui";
> +  version = "unstable-2023-02-21";

```suggestion
  version = "0-unstable-2023-02-21";
```
