From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] [python3Packages.]uv: remove `cmake`, reuse existing `uv` binary.
Date: Wed, 25 Jun 2025 20:08:16 +0000
Message-ID: <420015.c3005999689@nixpkgs.nixlore.dev>
In-Reply-To: <420015@nixpkgs.nixlore.dev>
References: <420015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420015#issuecomment-3005999689
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would review with aarch64-linux, but it's currently OOMing during the linker phase. CC @GaetanLepage @Prince213 .
I'll additionally backport `uv` when this PR is merged.
