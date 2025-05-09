From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.17.1 -> 1.18.0
Date: Fri, 09 May 2025 23:29:28 +0000
Message-ID: <405666.rc2082627081@nixpkgs.nixlore.dev>
In-Reply-To: <405666.patch.9f4d5af6082f@nixpkgs.nixlore.dev>
References: <405666@nixpkgs.nixlore.dev> <405666.patch.9f4d5af6082f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405666#discussion_r2082627081
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -44,7 +44,7 @@ in
>  buildGoModule (finalAttrs: {
>    inherit pname version src;
>  
> -  vendorHash = "sha256-v9GsTUzBYfjh6/ETBbFpN5dqMzMaOz8w39Xz1omaPJE=";
> +  vendorHash = "sha256-hTKTTBmfMGv6I+4YbWrOt6F+qD6ysVYi+DEC1konBFk=";

```suggestion
  vendorHash = "sha256-EOT/sdVINj9oO1jZHPYB3jQ+XApf9eCUKuMY0tV+vpg=";
```
