From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove with lib from meta
Date: Sun, 19 Jan 2025 13:01:22 +0000
Message-ID: <371862.c2600850927@nixpkgs.nixlore.dev>
In-Reply-To: <371862@nixpkgs.nixlore.dev>
References: <371862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371862#issuecomment-2600850927
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ratchet check I am introducing into nixpkgs-vet would already let the user know if new occurences of a open ended with is introduced, so in a init scenario it would already fail CI. For existing packages it would be green, like how it's happening with pkgs/by-name.

This, as discussed in nixpkgs architecture, is already the expected behaviour so it seems the check is ready.
