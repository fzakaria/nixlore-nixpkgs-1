From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat: use a static user
Date: Tue, 10 Jun 2025 05:04:21 +0000
Message-ID: <415304.c2957688797@nixpkgs.nixlore.dev>
In-Reply-To: <415304@nixpkgs.nixlore.dev>
References: <415304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415304#issuecomment-2957688797
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does the uid/gid have to be fixed? Nixos will pick uid/gid upon creation and persist them per host

Hmm, it probably does not *have* to be fixed, but from what I have gathered (from discussions online, and similar services) it seems to be preferred, if only to keep the module deterministic?
