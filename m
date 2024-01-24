From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Wed, 24 Jan 2024 20:11:55 +0000
Message-ID: <283071.rc1465485640@nixpkgs.nixlore.dev>
In-Reply-To: <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1465485640
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix

@ofborg build mpich openmpi slurm
@ofborg test slurm
