From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hikounomizu: 1.0.1 -> 1.1
Date: Mon, 14 Oct 2024 16:47:43 +0000
Message-ID: <348246.c2411770317@nixpkgs.nixlore.dev>
In-Reply-To: <348246@nixpkgs.nixlore.dev>
References: <348246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348246#issuecomment-2411770317
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on x86_64-Linux though fontconfig crashes and coredumps several times.

@fgaz please build this and confirm the result is playable. Those fontconfig failures make me suspicious.

EDIT: Builds on Darwin, with font issues (game title is only showing its upper half.)
