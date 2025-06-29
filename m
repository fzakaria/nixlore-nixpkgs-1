From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sun, 29 Jun 2025 15:00:10 +0000
Message-ID: <420797.c3016769441@nixpkgs.nixlore.dev>
In-Reply-To: <420797@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#issuecomment-3016769441
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we definitely want to do this in the wrapper, rather than the build system? The existing flag set in the wrapper is a bit of a special case where it was the only feasible way to do it…
