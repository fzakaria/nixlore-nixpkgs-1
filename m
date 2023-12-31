From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Sun, 31 Dec 2023 14:56:34 +0000
Message-ID: <275214.c1872968626@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1872968626
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're marking bootstrap packages as binary, then technically we should also mark stdenv's bootstrap-tools, and then everything will be disabled for non-allownonsource users.

I thought that's good and will be resolved by minimal-bootstrap. Before we get a fully bootstrapable system I thought it's reasonable to tell the user the truth. I noticed this because the jdk used to bootstrap openjdk is also marked.
