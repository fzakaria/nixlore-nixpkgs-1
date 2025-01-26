From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 18:02:47 +0000
Message-ID: <372510.rc1929834901@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929834901
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "spectra";
> +  version = "0.0.11";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jsvine";
> +    repo = "spectra";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
