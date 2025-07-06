From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sun, 06 Jul 2025 12:34:04 +0000
Message-ID: <406638.rc2188234826@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2187771192@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2187771192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2188234826
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -1,13 +1,199 @@
> [...]
> +      "LINUX_BACKEND_MODULES"
> +      "XENSTORED"
> +      "XEN_LOG_DIR"
> +      "XEN_RUN_DIR"
> +      "XEN_SCRIPT_DIR"
> +      "qemu_xen_path"
> +      "qemu_xen_systemd"
> +      "sbindir"

Nothing really actionable -- I was confused by them initially, so I wrote a little explanation for myself.
