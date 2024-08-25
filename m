From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-comfy: 1.4.0 -> 2.0.0
Date: Sun, 25 Aug 2024 13:15:06 +0000
Message-ID: <336594.c2308833191@nixpkgs.nixlore.dev>
In-Reply-To: <336594@nixpkgs.nixlore.dev>
References: <336594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336594#issuecomment-2308833191
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I fixed the issue by removing the broken `installPhase` and inheriting it instead.
