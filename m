From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs: Parsing error when nesting blocks without ::::
Date: Mon, 02 Dec 2024 08:11:17 +0000
Message-ID: <360750.c2510842823@nixpkgs.nixlore.dev>
In-Reply-To: <360750@nixpkgs.nixlore.dev>
References: <360750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360750#issuecomment-2510842823
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is clearly nrd. My hunch is that fixing this will require staring at the code quite a bit (even if the fix will be a two-liner), so the most effective workaround would simply be documenting the intended (nesting with more repetitions) behavior for now. It's not really wrong that it will do the wrong thing if held wrong, so throwing an error is merely nice to have.

If I'm wrong and this is a quick fix, I'll of course gladly merge a PR with regression tests.
