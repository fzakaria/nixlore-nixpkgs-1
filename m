From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Come up with a more appropriate flag name for the confusing `--use-remote-sudo`
Date: Sun, 30 Mar 2025 14:18:03 +0000
Message-ID: <342657.c2764584174@nixpkgs.nixlore.dev>
In-Reply-To: <342657@nixpkgs.nixlore.dev>
References: <342657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342657#issuecomment-2764584174
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know how annoying it is to have to explain things that you can easily figure out yourself?

https://github.com/NixOS/nixpkgs/blob/0ead593c55ef659b75a04fd8cbc92c38090d054c/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py#L163-L167

It also very helpfully gives an error if you forget to use the new remote-related flag correctly.

https://github.com/NixOS/nixpkgs/blob/5cbdedb01ff4c92c12bf3b4cb9f3b359e1cac834/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L150-L153
