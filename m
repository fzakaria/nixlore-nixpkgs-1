From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sun, 06 Jul 2025 13:22:19 +0000
Message-ID: <405548.c3041504553@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3041504553
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read that PR correctly, there was no licence in the repository at *all* previously, and they have just pinged every past contributor saying they’re going to assume their changes were under MIT without there having previously been any indication of that?

That is, uh, not how it works. If I understand correctly, then this is going to have to be `lib.licenses.unfree` with a big warning in a comment forever unless all the previous contributors agree to the change or their contributions are rewritten or can be shown to be too trivial to be copyrightable.
