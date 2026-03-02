From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gd: clean up; lib/licenses: add GD License
Date: Mon, 02 Mar 2026 10:43:55 +0000
Message-ID: <391525.rc2871715550@nixpkgs.nixlore.dev>
In-Reply-To: <391525.patch.44e358fa8179@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev> <391525.patch.44e358fa8179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525#discussion_r2871715550
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -654,6 +654,12 @@ lib.mapAttrs mkLicense (
>        url = "https://geant4.web.cern.ch/geant4/license/LICENSE.html";
>      };
>  
> +    gd = {
> +      spdxId = "GD";
> +      fullName = "GD License";
> +      url = "https://github.com/libgd/libgd/blob/master/COPYING";

We don't want a url if we already have a spdxId set as it gets auto generated  from that.
```suggestion
```
