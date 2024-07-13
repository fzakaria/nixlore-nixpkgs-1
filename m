From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `pacret` hardening flag on aarch64
Date: Sat, 13 Jul 2024 15:36:28 +0000
Message-ID: <324429.c2226959991@nixpkgs.nixlore.dev>
In-Reply-To: <324429@nixpkgs.nixlore.dev>
References: <324429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324429#issuecomment-2226959991
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built up to `pkgsExtraHardening.ffmpeg` and all the deps of `pkgsExtraHardening.firefox` (I'm a bit short on RAM to fully build Firefox without it being too annoying) on a NixOS M1 Pro. I have not been able to identify an issue.
