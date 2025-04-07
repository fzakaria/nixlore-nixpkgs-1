From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restique: unstable-2022-11-29 -> 0-unstable-2024-10-20; move to pkgs/by-name
Date: Mon, 07 Apr 2025 15:14:25 +0000
Message-ID: <394340.rc2031471820@nixpkgs.nixlore.dev>
In-Reply-To: <394340.patch.99f6d318cba3@nixpkgs.nixlore.dev>
References: <394340@nixpkgs.nixlore.dev> <394340.patch.99f6d318cba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394340#discussion_r2031471820
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restique/package.nix b/pkgs/by-name/re/restique/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  cmake,
> +  libsecret,
> +  restic,
> +}:
> +
> +libsForQt5.mkDerivation {
> +  pname = "restique";
> +  version = "unstable-2024-10-20";

```suggestion
  version = "0-unstable-2024-10-20";
```
