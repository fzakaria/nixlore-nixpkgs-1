From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Fri, 12 Jul 2024 14:45:30 +0000
Message-ID: <326374.c2225749063@nixpkgs.nixlore.dev>
In-Reply-To: <326374@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#issuecomment-2225749063
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because the new version of the minecraft launcher downloads itself to ~/.minecraft/launcher which can not be patched to run on nixos.

I'm glad I'm using prismlauncher and not this official crappy stuff, but I can help you take a look. Maybe we can correct its behavior by changing some environment variables?
