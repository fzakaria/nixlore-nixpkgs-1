From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] forgejo: refactor to support multiple versions, 7.0.5 -> 8.0.0, forgejo-lts: init at 7.0.6
Date: Wed, 07 Aug 2024 03:46:59 +0000
Message-ID: <331187.c2272559216@nixpkgs.nixlore.dev>
In-Reply-To: <331187@nixpkgs.nixlore.dev>
References: <331187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331187#issuecomment-2272559216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The file [it's complaining about](https://github.com/NixOS/nixpkgs/actions/runs/10172939034/job/28136256440?pr=331187) is `generic.nix`, a file that has been renamed and isn't new.
> 
> At least according to the github view, generic.nix is considered a new file and package.nix is just a modification. I'd say just go ahead and format it in that case since history is likely lost anyway.

Yeah, if Git can't detect the rename (though the sensitivity can also be adjusted locally), there's no way to distinguish it from a new file, reformatting seems good :)
