From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Fix regression in builder script
Date: Wed, 11 Sep 2024 23:38:03 +0000
Message-ID: <323962.c2344974597@nixpkgs.nixlore.dev>
In-Reply-To: <323962@nixpkgs.nixlore.dev>
References: <323962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323962#issuecomment-2344974597
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aktaboot I have just rebased.

Running `nix-build -A nixosTests.systemd-boot` works for me.
