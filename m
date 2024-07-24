From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: allow using the wayland frontend instead of the ibus one
Date: Wed, 24 Jul 2024 19:21:01 +0000
Message-ID: <303509.c2248740011@nixpkgs.nixlore.dev>
In-Reply-To: <303509@nixpkgs.nixlore.dev>
References: <303509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303509#issuecomment-2248740011
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way we could set the variables when we're in an X session, and not when we're in a Wayland session? I'm thinking here of the case where someone is switching back and forth between sessions. It would be too bad if this broke their X session.
