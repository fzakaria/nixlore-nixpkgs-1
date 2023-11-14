From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Tue, 14 Nov 2023 12:18:39 +0000
Message-ID: <266592.rc1392502884@nixpkgs.nixlore.dev>
In-Reply-To: <266592.r1729600450@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev> <266592.r1729600450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1392502884
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmo-rtl-sdr/package.nix b/pkgs/by-name/os/osmo-rtl-sdr/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, fetchFromGitea
> +, cmake
> +, pkg-config
> +, libusb1
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "osmo-rtl-sdr";

I think making the variant a suffix is maybe better?
```suggestion
  pname = "rtl-sdr-osmocom";
```

Please also move it then to the corresponding by-name path.
