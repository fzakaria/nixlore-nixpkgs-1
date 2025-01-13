From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Mon, 13 Jan 2025 18:12:29 +0000
Message-ID: <373332.c2587860432@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#issuecomment-2587860432
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, it's `toGNUCommandLine` that returns a list. `toGNUCommandLineShell` is a wrapper adding `escapeShellArgs`.

Right, though both of those functions get the new `wrappingValueString` argument.

I guess I'll rephrase my question: What's your use case for needing `--foo="bar"`?
