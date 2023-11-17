From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Fri, 17 Nov 2023 14:59:36 +0000
Message-ID: <267936.c1816579860@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#issuecomment-1816579860
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa should I revert https://github.com/NixOS/nixpkgs/pull/267936/commits/850562a6392fac456374349ace720fc23094e9a8 as well? I think what we really want here is `StateDirectory`, and that requires the deprecation cycle I guess
