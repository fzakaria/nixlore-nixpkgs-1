From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hilbish: 2.3.2 -> 2.3.3
Date: Mon, 04 Nov 2024 19:01:29 +0000
Message-ID: <353572.rc1828238691@nixpkgs.nixlore.dev>
In-Reply-To: <353572.patch.57b696fa7d98@nixpkgs.nixlore.dev>
References: <353572@nixpkgs.nixlore.dev> <353572.patch.57b696fa7d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353572#discussion_r1828238691
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hilbish/default.nix b/pkgs/shells/hilbish/default.nix
> @@ -2,19 +2,19 @@
> [...]
> +  version = "2.3.3";
>  
>    src = fetchFromGitHub {
>      owner = "Rosettea";
>      repo = "Hilbish";
> -    rev = "v${version}";
> -    hash = "sha256-bCV9hiTvtkdEMPEn9r5PxB+MqJk030E5YISN8B/4h4A=";
> +    rev = "3da150bb6438b76b0f3bf26406f9311ed970dc2b";

```suggestion
    rev = "refs/tags/v${version}";
```
