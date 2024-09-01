From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: support aarch64-darwin as a hostPlatform
Date: Sun, 01 Sep 2024 03:18:57 +0000
Message-ID: <328712.c2323144001@nixpkgs.nixlore.dev>
In-Reply-To: <328712@nixpkgs.nixlore.dev>
References: <328712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328712#issuecomment-2323144001
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe we should use `broken` instead? Or even condition `platforms` based on what `stdenv.targetPlatform` is? That feel gross, but…
