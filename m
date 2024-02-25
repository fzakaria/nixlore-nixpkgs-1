From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sun, 25 Feb 2024 14:08:40 +0000
Message-ID: <291353.c1962952991@nixpkgs.nixlore.dev>
In-Reply-To: <291353@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#issuecomment-1962952991
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ExecStart = [ "" "something else" ] is an example of a systemd override

I'm aware of these, and even can kind of explain to myself how this works. Still, I'd prefer if we had some unit files that would work out of the box in `systemd.packages` without the need to overriding them in the first place.

If it doesn't work that way, we can just write the `systemd.services.*` etc from scratch using nix.
