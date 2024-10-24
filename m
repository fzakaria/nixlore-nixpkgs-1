From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openseeface: init at 1.20.4-unstable-2024-09-21
Date: Thu, 24 Oct 2024 07:47:16 +0000
Message-ID: <289617.rc1814448030@nixpkgs.nixlore.dev>
In-Reply-To: <289617.patch.9477947a1a79@nixpkgs.nixlore.dev>
References: <289617@nixpkgs.nixlore.dev> <289617.patch.9477947a1a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289617#discussion_r1814448030
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openseeface/package.nix b/pkgs/by-name/op/openseeface/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      pillow
> +      numpy
> +    ]
> +  );
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "openseeface";
> +  version = "1.20.4-unstable-2024-01-25";

There have been new commits by now
