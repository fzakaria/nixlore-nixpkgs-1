From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.31.2 -> 1.32.0
Date: Fri, 13 Dec 2024 09:57:54 +0000
Message-ID: <364848.c2541034930@nixpkgs.nixlore.dev>
In-Reply-To: <364848@nixpkgs.nixlore.dev>
References: <364848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364848#issuecomment-2541034930
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally hoping to land https://github.com/NixOS/nixpkgs/pull/364558 before this, since kubelet appears broken with containerd 2.x right now, so the tests don't work, but I'm going on vacation after today, so unsure if I'll succeed. If it doesn't happen, I don't think this kubernetes upgrade is dangerous regardless.
