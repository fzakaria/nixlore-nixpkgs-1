From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: add readme with eol-policy
Date: Sun, 09 Jun 2024 11:55:26 +0000
Message-ID: <317281.c2156493179@nixpkgs.nixlore.dev>
In-Reply-To: <317281@nixpkgs.nixlore.dev>
References: <317281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317281#issuecomment-2156493179
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Putting it in manual will make it less visible for the random package updater, though.

I can only speak for me here, but I usually just do `nix edit -f. postgresql` to edit the expressions (or use `find`) and I can't recall having checked for a README once (also because I'm not aware of READMEs in pkgs-subdirs being a thing).

I think it's where I would've put it and having it in a _manual_ kinda makes sense. But at the end of the day, I think we'll have to link it to anyone who asks anyways.
