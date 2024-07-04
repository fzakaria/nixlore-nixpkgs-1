From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-release-cli: init at 0.18.0
Date: Thu, 04 Jul 2024 16:50:39 +0000
Message-ID: <323147.rc1665915749@nixpkgs.nixlore.dev>
In-Reply-To: <323147.patch.2582c01cfaba@nixpkgs.nixlore.dev>
References: <323147@nixpkgs.nixlore.dev> <323147.patch.2582c01cfaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323147#discussion_r1665915749
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-CCSice/uMf2OfFNEpwwhX6A0wrSsC1v9XWEhAAwQRso=";
> +  };
> +
> +  vendorHash = "sha256-UwDMRsWbk8rEv2d5FssIzCLby68YZULoxd3/JGLsCQU=";
> +
> +  meta = {
> +    description = "GitLab toolset to create, retrieve and update releases";

Quoting the section [Meta attributes in `pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes):
> `meta.description` must:
> …
> ○ Not start with the package name.
>   ■ More generally, it should not refer to the package name.


```suggestion
    description = "Toolset to create, retrieve and update releases";
```
