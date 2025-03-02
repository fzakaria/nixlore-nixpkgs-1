From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: unleashed-recompiled
Date: Sun, 02 Mar 2025 17:14:53 +0000
Message-ID: <386262.c2692822814@nixpkgs.nixlore.dev>
In-Reply-To: <386262@nixpkgs.nixlore.dev>
References: <386262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386262#issuecomment-2692822814
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's obviously not ideal, but the official flatpak version should probably still work on NixOS if you want to try that.

Yeah, that's how I've been playing. The non-flatpak artifact from their CI works as well, at least through a distrobox container. `steam-run` yells about a missing `libSM`, at least for me.
