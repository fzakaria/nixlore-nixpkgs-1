From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: implement auto-restart & rework dependencies of postgresql.target
Date: Wed, 06 Aug 2025 21:55:22 +0000
Message-ID: <424625.c3161754981@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625#issuecomment-3161754981
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, that question slipped.

The changed options are meant to achieve the same as the bindsTo, but with a different timing. These issues didn't apply to -setup since it doesn't use bindsTo. ALso checked that this behaves correctly.
