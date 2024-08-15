From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix env pass through with structured attrs
Date: Thu, 15 Aug 2024 04:25:46 +0000
Message-ID: <334772.c2290554496@nixpkgs.nixlore.dev>
In-Reply-To: <334772@nixpkgs.nixlore.dev>
References: <334772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334772#issuecomment-2290554496
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m too tired to understand the subtleties here right now, but FWIW you don’t need to target `staging` for that reason. `master` is automatically merged into `staging` on a regular basis, so there’s no much lag between a change landing in `master` and a `staging` PR being able to make use of it.
