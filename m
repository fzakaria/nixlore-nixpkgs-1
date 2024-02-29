From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl: add comment why enableParallelBuilding is disabled
Date: Thu, 29 Feb 2024 17:29:18 +0000
Message-ID: <292344.c1971621369@nixpkgs.nixlore.dev>
In-Reply-To: <292344@nixpkgs.nixlore.dev>
References: <292344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292344#issuecomment-1971621369
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perl.overrideAttrs { enableParallelBuild = true; }` works on x86_64-linux with 32 threads so it should definitely be re-enabled at least conditionally
