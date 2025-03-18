From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Tue, 18 Mar 2025 14:18:23 +0000
Message-ID: <390624.rc2001168356@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc1999791213@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc1999791213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2001168356
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -1950,21 +1983,6 @@
> [...]
> -  ],
> -  "ssec-pkgs-ociTools-buildContainer-inputs": [
> -    "index.html#ssec-pkgs-ociTools-buildContainer-inputs"
> -  ],
> -  "ssec-pkgs-ociTools-buildContainer-examples": [
> -    "index.html#ssec-pkgs-ociTools-buildContainer-examples"
> -  ],
> -  "ex-ociTools-buildContainer-bash": [

> You've added an error not a warning, which forces users to migrate on update rather than giving a release cycle worth of advance time, which we typically do with changes of such scope.

Fair. I'll re-introduce the `buildContainer` interface with a warning and reinstantiate the relevant old doc sections, also with a warning. In that case, I'd not even add a relocation for these yet. Are you fine with this? Or would you not keep the old documentation at all and instead have relocations?
