From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 26 Dec 2024 21:21:30 +0000
Message-ID: <366528.rc1898112803@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1898112339@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1898112339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1898112803
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,27 @@
>    extraCmakeFlags ? { },

Alternatively, one could cut off some of the combinations of arguments using `assert`s...
