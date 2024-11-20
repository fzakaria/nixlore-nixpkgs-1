From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-timer: init at 1.1.1
Date: Wed, 20 Nov 2024 06:12:39 +0000
Message-ID: <357092.rc1849609339@nixpkgs.nixlore.dev>
In-Reply-To: <357092.patch.6a9900c19feb@nixpkgs.nixlore.dev>
References: <357092@nixpkgs.nixlore.dev> <357092.patch.6a9900c19feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357092#discussion_r1849609339
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "efogdev";
> +    repo = "mpris-timer";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-Ak9DASAfW+dOhfbQDRAZJ1YD8j5Fcpz05jlXlUG1ydo=";
> +  };
> +  vendorHash = "sha256-APcQgNEn7ULIjBk7f4q6MMSX9k58+F7vzgUDiIZ3Jxc=";
> +
> +  nativeBuildInputs = [

```suggestion
  nativeBuildInputs = [
    glib
```
And explicitly pull in glib for `glib-compile-schemas`
