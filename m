From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] httping: 2.9 -> 3.6
Date: Thu, 13 Jun 2024 08:10:19 +0000
Message-ID: <300106.rc1637780589@nixpkgs.nixlore.dev>
In-Reply-To: <300106.patch.8e6c03f300aa@nixpkgs.nixlore.dev>
References: <300106@nixpkgs.nixlore.dev> <300106.patch.8e6c03f300aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300106#discussion_r1637780589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httping/package.nix b/pkgs/by-name/ht/httping/package.nix
> @@ -0,0 +1,71 @@
> +{
> +  cmake,
> +  fetchFromGitHub,
> +  fftw ? null,

```suggestion
  fftw,
```
that's not null
