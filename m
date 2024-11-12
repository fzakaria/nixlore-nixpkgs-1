From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: Consolidate the wantedBy of user and system units behind a autoStart boolean option
Date: Tue, 12 Nov 2024 16:07:24 +0000
Message-ID: <353371.c2470938755@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371#issuecomment-2470938755
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems that this option would be kinda irrelevant because one could just mkForce the stuff out and that would result in the same thing.
