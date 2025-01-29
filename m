From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reader: 0.4.5 -> 0.4.6
Date: Wed, 29 Jan 2025 23:51:39 +0000
Message-ID: <377836.rc1934820172@nixpkgs.nixlore.dev>
In-Reply-To: <377836.patch.a709ef56e682@nixpkgs.nixlore.dev>
References: <377836@nixpkgs.nixlore.dev> <377836.patch.a709ef56e682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377836#discussion_r1934820172
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
> @@ -6,16 +6,16 @@
> [...]
>      pname = "reader";
> -    version = "0.4.5";
> +    version = "0.4.6";
>  
>      src = fetchFromGitHub {
>        owner = "mrusme";
>        repo = "reader";
>        rev = "v${self.version}";

```suggestion
      tag = "v${self.version}";
```
