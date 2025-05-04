From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 17:57:15 +0000
Message-ID: <403993.c2849339647@nixpkgs.nixlore.dev>
In-Reply-To: <403993@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#issuecomment-2849339647
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version is a verbatim revert of the original drop patch. I'm leaving other concerns (maybe removing /bin/ wrapper; update script cleanup, refactoring into a separate darwin.nix... to maintainers and/or separate PRs).
