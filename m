From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftop: init at 0.2.1
Date: Tue, 27 Feb 2024 10:14:46 +0000
Message-ID: <291722.rc1503982163@nixpkgs.nixlore.dev>
In-Reply-To: <291722.rc1503980622@nixpkgs.nixlore.dev>
References: <291722@nixpkgs.nixlore.dev> <291722.rc1503980622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291722#discussion_r1503982163
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    description = "Bpftop provides a dynamic real-time view of running eBPF programs";

Sorry I missed this the first time around - the description shouldn't refer to the package name (see [docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)).

Good to merge once this is addressed.
