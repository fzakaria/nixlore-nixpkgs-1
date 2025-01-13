From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Mon, 13 Jan 2025 01:23:19 +0000
Message-ID: <373332.c2586021770@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#issuecomment-2586021770
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the failing `lib` test, since it still expected the old format. Getting an error with nixpkgs-review, trying to debug if it's a me problem.
