From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Fri, 17 May 2024 11:30:46 +0000
Message-ID: <312338.rc1604829053@nixpkgs.nixlore.dev>
In-Reply-To: <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1604829053
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  pcre
> +}:
> +picom.overrideAttrs (
> +  finalAttrs: previousAttrs: {
> +    pname = "picom-pijulius";
> +    version = "2024-05-17-unstable";

My brain was afk as i was rechecking the version
 Looks like you missunderstood the version nameing sheme.

First should komme the last released version followed by -unstable- and finished with the date of the commit being refrenced in the format yyyy-mm-dd

```suggestion
    version = "8.2-unstable-2024-04-30";
```
