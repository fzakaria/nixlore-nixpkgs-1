From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antiprism: 0.30 -> 0.32
Date: Wed, 06 Nov 2024 22:02:39 +0000
Message-ID: <354091.rc1831764683@nixpkgs.nixlore.dev>
In-Reply-To: <354091.patch.a3c418040504@nixpkgs.nixlore.dev>
References: <354091@nixpkgs.nixlore.dev> <354091.patch.a3c418040504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354091#discussion_r1831764683
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antiprism/package.nix b/pkgs/by-name/an/antiprism/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "0.32";
>  
>    src = fetchFromGitHub {
>      owner = "antiprism";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-dD3MH+KectuuKOYF7bqWtGsBo5zz+UMyY/io1tgXbgU=";
> +    sha256 = "sha256-0FkaIsZixYHP45H0gytnzlpRvNd8mMYjW22w15z3RH8=";

```suggestion
    hash = "sha256-0FkaIsZixYHP45H0gytnzlpRvNd8mMYjW22w15z3RH8=";
```

Nitpick: SRI hashes should use `hash`. (https://github.com/NixOS/nixpkgs/issues/325892)
