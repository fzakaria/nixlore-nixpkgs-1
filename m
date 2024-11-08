From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Fri, 08 Nov 2024 13:51:27 +0000
Message-ID: <353783.rc1834438630@nixpkgs.nixlore.dev>
In-Reply-To: <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev> <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1834438630
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = ./yarn.lock;
> +    hash = "sha256-t9GYFqKY3YZ/l5LZXIHIgehgvxIbMMuYLwXvvdQaryM=";
> +  };
> +
> +  # Upstream yarn.lock and package.json out of sync
> +  # https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1830882396

Feel free to include the new issue in the upstream repo in the comment here.
```suggestion
  # https://github.com/InvoicePlane/InvoicePlane/issues/1109
```
