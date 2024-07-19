From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: only generate shell completions if possible
Date: Fri, 19 Jul 2024 12:10:58 +0000
Message-ID: <328029.c2239006666@nixpkgs.nixlore.dev>
In-Reply-To: <328029@nixpkgs.nixlore.dev>
References: <328029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328029#issuecomment-2239006666
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've read many conflicting opinions over the last couple of weeks regarding handling shell completions for cross builds for various packages and I was just applying the simplest way to avoid the build failure - I do not have the bandwidth at the moment to work on more complicated solutions. Feel free to either merge this PR as a (temporary) solution or to close it and replace it with a different PR.
