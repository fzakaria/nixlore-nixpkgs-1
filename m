From: "joscha" <joscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagspaces: init at 5.9.2
Date: Tue, 26 Nov 2024 09:56:35 +0000
Message-ID: <336094.rc1858168780@nixpkgs.nixlore.dev>
In-Reply-To: <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
References: <336094@nixpkgs.nixlore.dev> <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336094#discussion_r1858168780
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tagspaces/package.nix b/pkgs/by-name/ta/tagspaces/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  libGL,
> +  libnotify,
> +  libsecret,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tagspaces";
> +  version = "5.9.2";

```suggestion
  version = "6.1.0";
```
