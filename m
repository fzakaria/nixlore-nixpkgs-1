From: "Tibso" <Tibso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Mon, 07 Jul 2025 20:57:35 +0000
Message-ID: <405548.c3046501707@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3046501707
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so if I understand the licensing issue correctly, the Amulet license is somehow flawed.
Therefore, I have to remove the Amulet license (`lib.licenses.amulet`) and simply use `lib.licenses.unfree` for the Amulet application and the python modules?
Or the scuffed Amulet license is fine as it is configured now?

I looked at #422452 and there seem to be other issues I haven't encountered myself that would need fixing, but I could work with @erkingoksuu on a following PR to add his fixes.

I'll update this PR for version 0.10.44 whenever I have a bit of time.

I'd really like to be done with this PR as it adds me in the maintainer list and there are other PRs that I would like to do. =)
