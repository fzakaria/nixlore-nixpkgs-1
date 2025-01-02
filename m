From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 02 Jan 2025 11:47:17 +0000
Message-ID: <366528.rc1900799029@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1898112339@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1898112339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1900799029
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,27 @@
>    extraCmakeFlags ? { },

I suppose

>  "the user is on their own" and they should just use overrideAttrs to add -D flags manually.

...is my stance on this, but it's obviously a compromise
