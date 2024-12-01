From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: nvimRequireChecks and nvimSkipModules for new nvimRequireCheckHook
Date: Sun, 01 Dec 2024 20:42:40 +0000
Message-ID: <360800.c2510243615@nixpkgs.nixlore.dev>
In-Reply-To: <360800@nixpkgs.nixlore.dev>
References: <360800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360800#issuecomment-2510243615
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unusual to start merging unused code. As I feared the number of false positives is concerning. almost 700 lines (and that is without https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2509823495) that doesn't bring much in terms of robustness.
