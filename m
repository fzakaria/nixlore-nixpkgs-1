From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kulala-fmt: 1.4.0 -> 2.10.0
Date: Thu, 20 Mar 2025 19:52:56 +0000
Message-ID: <391575.rc2006350917@nixpkgs.nixlore.dev>
In-Reply-To: <391575.patch.cb9e77237352@nixpkgs.nixlore.dev>
References: <391575@nixpkgs.nixlore.dev> <391575.patch.cb9e77237352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391575#discussion_r2006350917
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
> @@ -1,29 +1,28 @@
> [...]
>    pname = "kulala-fmt";
> -  version = "1.4.0";
> +  version = "2.7.1";
>  
>    src = fetchFromGitHub {
>      owner = "mistweaverco";
>      repo = "kulala-fmt";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
