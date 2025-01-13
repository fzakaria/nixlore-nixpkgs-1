From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Mon, 13 Jan 2025 17:33:20 +0000
Message-ID: <373332.r2547326520@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#pullrequestreview-2547326520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't sound right, the point of `toGNUCommandLineShell` is to return a list of arguments, which you can then use with e.g. `escapeShellArgs` (or some different escaping mechanism) to turn it into a string suitable to pass to e.g. bash. Is there a reason this doesn't work for you? https://github.com/NixOS/nixpkgs/issues/373291 doesn't mention anything about that.
