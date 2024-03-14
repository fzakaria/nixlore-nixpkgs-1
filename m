From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iotas: 0.2.7 -> 0.2.10
Date: Thu, 14 Mar 2024 18:20:12 +0000
Message-ID: <295645.rc1525321245@nixpkgs.nixlore.dev>
In-Reply-To: <295645.patch.8988bbd387c9@nixpkgs.nixlore.dev>
References: <295645@nixpkgs.nixlore.dev> <295645.patch.8988bbd387c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295645#discussion_r1525321245
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/iotas/default.nix b/pkgs/applications/office/iotas/default.nix
> @@ -19,15 +19,15 @@
> [...]
> -  version = "0.2.7";
> -  format = "other";
> +  version = "0.2.10";
> +  pyproject = false;
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
>      owner = "cheywood";

```suggestion
    owner = "World";
```
