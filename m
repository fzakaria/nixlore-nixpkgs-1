From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 13:29:07 +0000
Message-ID: <317646.rc1629541927@nixpkgs.nixlore.dev>
In-Reply-To: <317646@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#discussion_r1629541927
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
> @@ -3,4 +3,5 @@
>  mkDerivation {
>    version = "25.3.2.12";
>    sha256 = "sha256-ZqyJtKr0QdzuuzKnJ/S6Z4cGLWolVMVWcMuAHyOGzkQ=";
> +  patchShell = false;

```suggestion
```
