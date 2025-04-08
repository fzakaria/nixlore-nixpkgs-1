From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: build against sdl3
Date: Tue, 08 Apr 2025 17:23:56 +0000
Message-ID: <393673.c2787165256@nixpkgs.nixlore.dev>
In-Reply-To: <393673@nixpkgs.nixlore.dev>
References: <393673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393673#issuecomment-2787165256
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

investigating, drafting until i have either a repro or a definitive answer

Upstream supports both sdl versions, it really shouldn't just straight segfault. This is concerning, especially because sdl3 will become load-bearing via sdl2-compat once current staging-next cycle gets merged.
The stack trace does point to sdl indeed...
