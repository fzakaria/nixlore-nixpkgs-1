From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Sat, 04 Jan 2025 18:24:16 +0000
Message-ID: <354855.c2571375478@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2571375478
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main motivation is to fix VTK on darwin, which doesn't build on master: https://hydra.nixos.org/job/nixpkgs/trunk/vtk.aarch64-darwin
(which effectively made the pydicom update untestable on darwin...)

I'll check if the workaround also applies for VTK 9.2.6, and if so, move the last two commits to a separate PR.
