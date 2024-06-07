From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.12.0 -> 0.12.1
Date: Fri, 07 Jun 2024 07:38:19 +0000
Message-ID: <317896.c2154270515@nixpkgs.nixlore.dev>
In-Reply-To: <317896@nixpkgs.nixlore.dev>
References: <317896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317896#issuecomment-2154270515
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin / clang are broken due to https://github.com/NixOS/nixpkgs/issues/317055 (seems to be an issue with cmake getting libclang in the bin search path and trying to build with unwrapped clang when strictDeps = true)
