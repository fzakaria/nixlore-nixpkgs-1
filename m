From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.5
Date: Fri, 09 May 2025 12:37:36 +0000
Message-ID: <405281.c2866388646@nixpkgs.nixlore.dev>
In-Reply-To: <405281@nixpkgs.nixlore.dev>
References: <405281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405281#issuecomment-2866388646
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we backport package additions to stable (25.05)?

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations. Here are some examples of backwards-compatible changes that are okay to backport:
>
>    ✔️ **New packages**, modules and functions
