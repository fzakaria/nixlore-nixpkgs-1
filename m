From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heroic
Date: Mon, 30 Oct 2023 13:38:23 +0000
Message-ID: <264156.c1785221771@nixpkgs.nixlore.dev>
In-Reply-To: <264156@nixpkgs.nixlore.dev>
References: <264156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264156#issuecomment-1785221771
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn to get the full stack trace to show up I passed `--show-trace` to `nixos-rebuild switch`. Then I scrolled through the stack trace until I found a package name I recognised from my config

Without `--show-trace` the part that mentioned the `heroic` package was hidden
