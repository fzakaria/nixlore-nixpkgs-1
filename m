From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkdown: init at 1.6.1
Date: Sat, 13 Jun 2026 18:57:13 +0000
Message-ID: <422160.rc3408438360@nixpkgs.nixlore.dev>
In-Reply-To: <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
References: <422160@nixpkgs.nixlore.dev> <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422160#discussion_r3408438360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    "-Dfile.encoding=utf-8"
> +    # Display useful messages for troubleshooting
> +    "--stacktrace"
> +    "--info"
> +  ];
> +
> +  # TODO: Enable
> +  # Right now, too many tests that depend on networking and no clear way to disable

```suggestion
  # Too many tests that depend on networking and there is no clear way to disable them
```
