From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 17:03:37 +0000
Message-ID: <296134.c2040271646@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040271646
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the latter will fail in middle

That's hitting an error specific to your changed nuget-to-nix.  I'm curious what happens with the existing one.

What I'd expect to happen is that .nupkg.metadata would contain a reference to `https://nuget.pkg.github.com/anpin/download`, and as long as no preceding sources have it, it should output that one.
