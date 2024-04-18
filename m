From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Thu, 18 Apr 2024 19:07:35 +0000
Message-ID: <297475.c2064987603@nixpkgs.nixlore.dev>
In-Reply-To: <297475@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#issuecomment-2064987603
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you also turn meta.platforms into an argument that defaults to edk2.meta.platforms but is overridden for the cloudHypervisor?

A verbatim `platforms` didn't work as nixpkgs would inject `pkgs.platforms` then. I went for `metaPlatforms` instead.
