From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssg: init at 0-unstable-2024-11-23
Date: Wed, 15 Jan 2025 07:46:44 +0000
Message-ID: <358312.rc1916074712@nixpkgs.nixlore.dev>
In-Reply-To: <358312.rc1910579124@nixpkgs.nixlore.dev>
References: <358312@nixpkgs.nixlore.dev> <358312.rc1910579124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358312#discussion_r1916074712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-NxfZbwKo8SY0XfWivQ42cNqIbJQ1EBsxPFr70ZU9G6E=";
> +
> +  ldFlags = [
> +    "-s"
> +    "-w"
> +  ];
> +

I'm not sure the `gitUnstableScript` is enough to update go packages. Maybe it's better to use @l1npengtul 's suggestion.
