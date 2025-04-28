From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Mon, 28 Apr 2025 21:03:35 +0000
Message-ID: <402472.rc2064722684@nixpkgs.nixlore.dev>
In-Reply-To: <402472.patch.59a57736847d@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev> <402472.patch.59a57736847d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#discussion_r2064722684
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mold/package.nix b/pkgs/by-name/mo/mold/package.nix
> @@ -7,7 +7,7 @@
>    cmake,
>    mimalloc,
>    ninja,
> -  tbb,
> +  tbb_2022_0,

```suggestion
  tbb,
```
