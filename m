From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.13.1 -> 0.20.0
Date: Mon, 25 Mar 2024 11:47:01 +0000
Message-ID: <297661.rc1537460272@nixpkgs.nixlore.dev>
In-Reply-To: <297661.patch.e6bfa045b1f8@nixpkgs.nixlore.dev>
References: <297661@nixpkgs.nixlore.dev> <297661.patch.e6bfa045b1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297661#discussion_r1537460272
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -12,22 +12,25 @@
> [...]
> +    hash = "sha256-OnOayDxisvDd802kDKGctaQc5LyoyFfdfvC+2JpRjHY=";
>    };
> -  vendorHash = "sha256-swMvJe+Dz/kwPIStPlQ7d6U/UwXSMcJ3eONxjzebXCc=";
> +  vendorHash = "sha256-26sAKTJQ7Rf5KRlu7j5XiZVr6CkAC6fm60Pam7KH0uA=";
>  
>    patches = [
>      ./use-our-libbpf.patch
> +    ./update-pyroscope.patch

I would add a comment here explaining why this patch is needed and when is it supposed to be removed.
