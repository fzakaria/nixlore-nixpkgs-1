From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {kmscon,libtsm}: bump revision to latest
Date: Thu, 20 Feb 2025 13:22:05 +0000
Message-ID: <383631.rc1963556411@nixpkgs.nixlore.dev>
In-Reply-To: <383631.patch.71aecd746796@nixpkgs.nixlore.dev>
References: <383631@nixpkgs.nixlore.dev> <383631.patch.71aecd746796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383631#discussion_r1963556411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -17,18 +17,21 @@
> [...]
> +  version = "118558df168c92c2edd53325a5cbed4a4acb411a";
>  
>    src = fetchFromGitHub {
>      owner = "Aetf";
>      repo = "kmscon";
> -    rev = "v${version}";
> -    sha256 = "sha256-8owyyzCrZVbWXcCR+RA+m0MOrdzW+efI+rIMWEVEZ1o=";
> +    rev = "${version}";

```suggestion
    rev = "118558df168c92c2edd53325a5cbed4a4acb411a";
```
