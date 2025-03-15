From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sat, 15 Mar 2025 12:53:25 +0000
Message-ID: <390021.c2726529729@nixpkgs.nixlore.dev>
In-Reply-To: <390021@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021#issuecomment-2726529729
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I was under the impression that the point of pkgsStatic was for when you want to ship an executable to a non-nix machine and not worry about dependencies. The fact that pkgsStatic for freebsd can't do dynamic stuff is actually entirely intentional (by me even!) so I'll have to get that straightened out.
