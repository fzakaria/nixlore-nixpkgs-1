From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: drop symlinks & split outputs
Date: Mon, 25 Aug 2025 01:09:51 +0000
Message-ID: <276846.c3218539000@nixpkgs.nixlore.dev>
In-Reply-To: <276846@nixpkgs.nixlore.dev>
References: <276846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276846#issuecomment-3218539000
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocmPackages 6 still has similar opportunities to reduce bloat. Some things like tensile are less bad now than they were for late 5.x or 6.0 as we have compression for the .co and .hsaco files (and the .dat files upcoming in the 6.4 bump).

Tensile kernels aren't really optional for rocblas - the fallback kernels are slow.
It's definitely not optional for hipblaslt.
