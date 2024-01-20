From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 00:48:34 +0000
Message-ID: <282133.rc1460097903@nixpkgs.nixlore.dev>
In-Reply-To: <282133.r1834137761@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.r1834137761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460097903
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/fastcap/default.nix b/pkgs/applications/science/physics/fastcap/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.rle.mit.edu/cpg/codes/${pname}-${version}.tgz";
> +    sha256 = "0x37vfp6k0d2z3gnig0hbicvi0jp8v267xjnn3z8jdllpiaa6p3k";
> +  };
> +
> +  patches = [
> +    ./patches/fastcap-mulGlobal.patch
> +    ./patches/fastcap-mulSetup.patch

These patches could benefit from having names that indicate their purpose. Why were these patches created?
