From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Handle too-long tmpdir paths on macOS
Date: Thu, 25 Jan 2024 05:41:38 +0000
Message-ID: <283406.c1909393315@nixpkgs.nixlore.dev>
In-Reply-To: <283406@nixpkgs.nixlore.dev>
References: <283406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283406#issuecomment-1909393315
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if you could write a test for this, you can do it in a separate commit before this one, that way we could see that the test fails when run without this change, and this change makes the test succeed

~~I observe that sometimes, TMPDIR is set, sometimes it isn't. This way i don't know how to reproducibly make it fail.~~

It's too early in the morning. of course i can create a test where TMPDIR is set... will do
