From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 21:10:13 +0000
Message-ID: <348010.c2408701057@nixpkgs.nixlore.dev>
In-Reply-To: <348010@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#issuecomment-2408701057
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this actually needs an upstream issue. Contrary to what I initially believed, the platform _can_ actually be overwritten through `uname_*` make flags. Though it would sure be nice if this was documented at least.
