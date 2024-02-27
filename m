From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftop: init at 0.2.1
Date: Tue, 27 Feb 2024 07:01:57 +0000
Message-ID: <291722.rc1503730035@nixpkgs.nixlore.dev>
In-Reply-To: <291722.patch.4060be5bf0ff@nixpkgs.nixlore.dev>
References: <291722@nixpkgs.nixlore.dev> <291722.patch.4060be5bf0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291722#discussion_r1503730035
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [ elfutils zlib libbpf ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {
> +    description = "Bpftop provides a dynamic real-time view of running eBPF programs. It displays the average runtime, events per second, and estimated total CPU % for each program";

The description may be shorter.
