From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 06:50:15 +0000
Message-ID: <289108.rc1492023776@nixpkgs.nixlore.dev>
In-Reply-To: <289108.rc1491704963@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev> <289108.rc1491704963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1492023776
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix

Please use `lib.optionals` instead.
