From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Fix building cross-compilers for no_std targets.
Date: Thu, 04 Jan 2024 13:12:23 +0000
Message-ID: <278671.c1877074851@nixpkgs.nixlore.dev>
In-Reply-To: <278671@nixpkgs.nixlore.dev>
References: <278671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278671#issuecomment-1877074851
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another followup question: If we are not building the standard library, what _are_ we building? As far as I know the normal (non-cross) buildPackages.rustc can produce binaries for all targets.
