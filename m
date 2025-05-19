From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Mon, 19 May 2025 16:01:43 +0000
Message-ID: <400351.c2891545911@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2891545911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your position, because you don't want any breaking changes for existing use-cases.

My position is different, because I am not only OK with breaking changes, in small steps - in this case, I actively want them. If we ever want to get away from those variants, we must break them eventually. This seems like a reasonable first step.
