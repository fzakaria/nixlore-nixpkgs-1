From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahrplan: init at 1.1.2
Date: Sun, 20 Oct 2024 03:50:49 +0000
Message-ID: <349904.rc1807608553@nixpkgs.nixlore.dev>
In-Reply-To: <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
References: <349904@nixpkgs.nixlore.dev> <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349904#discussion_r1807608553
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fahrplan/package.nix b/pkgs/by-name/fa/fahrplan/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    requests
> +    texttable
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command line access to the SBB/CFF/FFS timetable with human readable argument parsing";
> +    homepage = "https://github.com/dbrgn/fahrplan";
> +    changelog = "https://github.com/dbrgn/fahrplan/blob/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/dbrgn/fahrplan/blob/${src.rev}/CHANGELOG.md";
```
