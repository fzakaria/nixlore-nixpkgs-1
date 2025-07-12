From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.19.2 -> 1.20.0
Date: Sat, 12 Jul 2025 18:16:53 +0000
Message-ID: <424358.c3065931031@nixpkgs.nixlore.dev>
In-Reply-To: <424358@nixpkgs.nixlore.dev>
References: <424358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424358#issuecomment-3065931031
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer electron-builder breaks arm64 darwin builds. Sent another PR that includes the fix for signature logic: https://github.com/NixOS/nixpkgs/pull/424651
