From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clpeak: 1.1.0 -> 1.1.4, unbreak
Date: Tue, 08 Apr 2025 15:46:25 +0000
Message-ID: <396985.rc2033502642@nixpkgs.nixlore.dev>
In-Reply-To: <396985.patch.a43b89e0efad@nixpkgs.nixlore.dev>
References: <396985@nixpkgs.nixlore.dev> <396985.patch.a43b89e0efad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396985#discussion_r2033502642
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clpeak/package.nix b/pkgs/by-name/cl/clpeak/package.nix
> @@ -5,40 +5,39 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "krrishnarraj";
>      repo = "clpeak";
> -    tag = version;
> +    tag = finalAttrs.version;
>      fetchSubmodules = true;
> -    sha256 = "1wkjpvn4r89c3y06rv7gfpwpqw6ljmqwz0w0mljl9y5hn1r4pkx2";
> +    sha256 = "sha256-unQLZ5EExL9lU2XuYLJjASeFzDA74+TnU0CQTWyNYiQ=";

```suggestion
    hash = "sha256-unQLZ5EExL9lU2XuYLJjASeFzDA74+TnU0CQTWyNYiQ=";
```
