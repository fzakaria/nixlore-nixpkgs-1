From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Mon, 08 Apr 2024 07:26:44 +0000
Message-ID: <301914.c2042042988@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#issuecomment-2042042988
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to comment further on the general approach, but regarding this bit:

> the build requires a .git folder to be deterministic (as build times and revision are based on the latest git commit).

This could be handled by putting the source code (sans `.git`) into a new Git repository with just one commit. Build times are generally stripped in Nix packages, so the commit date could be set to `1970-01-01T00:00:00+0000`.
