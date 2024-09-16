From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 09:18:05 +0000
Message-ID: <341856.rc1760800491@nixpkgs.nixlore.dev>
In-Reply-To: <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760800491
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "muse-sounds-manager";
> +  version = "1.1.0.587";
> +
> +  # Use web.archive.org since the upstream does not provide a stable
> +  # (versioned) URL.  To see if there are new versions, visit

If I understand correctly how it goes, perhaps it'd be more accurate:

```suggestion
  # (versioned) URL.  To see if there are new versions, we can only rely upon
  #  the web.archive.org's has archived the new version. To check that, Visit
```
