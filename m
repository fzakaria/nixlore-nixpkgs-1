From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Mon, 13 Jan 2025 01:37:19 +0000
Message-ID: <373332.c2586030239@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#issuecomment-2586030239
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it's an OOM error (according to https://github.com/Mic92/nixpkgs-review/issues/387). If someone with more RAM could run `nixpkgs-review`, I'd appreciate it.

Working on fixing the other lib test right now.
