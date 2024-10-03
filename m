From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] podman-desktop: 0.12.0 -> 1.13.2
Date: Thu, 03 Oct 2024 20:55:38 +0000
Message-ID: <343648.c2392319124@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648#issuecomment-2392319124
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed mac x86 build (the directory is just `dist/mac` in this case). Applying chmod hack for linux, since it looks like the error is otherwise identical to darwin.
