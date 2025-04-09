From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: 1.1.0 -> 1.1.1
Date: Wed, 09 Apr 2025 18:42:59 +0000
Message-ID: <396207.c2790628789@nixpkgs.nixlore.dev>
In-Reply-To: <396207@nixpkgs.nixlore.dev>
References: <396207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396207#issuecomment-2790628789
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/366656#issuecomment-2557887013 we found out that anything that rebuilds `qemu` has to go effectively to `staging` as nixos tests are heavyweight.
