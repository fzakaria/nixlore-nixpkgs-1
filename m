From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] docker_25: 25.0.6 -> 25.0.8
Date: Fri, 04 Apr 2025 14:59:38 +0000
Message-ID: <395994.c2778985992@nixpkgs.nixlore.dev>
In-Reply-To: <395994@nixpkgs.nixlore.dev>
References: <395994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395994#issuecomment-2778985992
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These builds are probably failing because we didn't backport
https://github.com/NixOS/nixpkgs/pull/364247 (specifically https://github.com/NixOS/nixpkgs/pull/364247/files#diff-44540c626f31ca0195ae717b70549d4b5288fc9406195ef468e9d34cd8e3e77bR48-R51)
https://github.com/NixOS/nixpkgs/pull/373636 
https://github.com/NixOS/nixpkgs/pull/376059
https://github.com/NixOS/nixpkgs/pull/394656
(yet).
