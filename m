From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Tue, 18 Mar 2025 06:04:59 +0000
Message-ID: <390624.rc2000273584@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc1999791213@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc1999791213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2000273584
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

I added a release note and a warning. Or do you mean an explicit note regarding buildContainer?
