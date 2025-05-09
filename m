From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: fix build on Darwin
Date: Fri, 09 May 2025 13:58:42 +0000
Message-ID: <405464.c2866658110@nixpkgs.nixlore.dev>
In-Reply-To: <405464@nixpkgs.nixlore.dev>
References: <405464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405464#issuecomment-2866658110
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo yes this should be closed - ultimately, the previous rpath things were hacks, and there is better ways to do this.
