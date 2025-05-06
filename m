From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 5.0.6 -> 5.0.7
Date: Tue, 06 May 2025 08:34:12 +0000
Message-ID: <402993.c2853713009@nixpkgs.nixlore.dev>
In-Reply-To: <402993@nixpkgs.nixlore.dev>
References: <402993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402993#issuecomment-2853713009
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid that so many tests failing / hanging is a sign of true incompatibility with openmpi 5.0.7 that users of mpi4py might observe too, so I'm hesitant to do so

Okay, I see, the hanging tests are probably not even related to dynamic process management (?).
