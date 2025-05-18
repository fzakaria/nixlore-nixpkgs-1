From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sun, 18 May 2025 17:56:21 +0000
Message-ID: <404045.c2889125357@nixpkgs.nixlore.dev>
In-Reply-To: <404045@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#issuecomment-2889125357
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free to add yourself as a reviewer to the anki package too if you want btw.

Have done so, now.

> I think my only other sorta idle observation is that `home-manager` could have an `anki` module that actually installs the files to the user's home directory, which seems like it could accomplish a similar thing to this without needing a patch.
> 
> We've got plenty of prior art for things like this in nixpkgs though, and if it were just in home-manager, it'd feel weird to add addons into the nixpkgs tree, so I feel like having it here definitely makes sense.

I've actually already made a home-manager module for both this and general configuration. 
What you said was basically my thought process. The place for add-ons is nixpkgs, and it wouldn't make sense to add them to nixpkgs without an in-tree way to use them.
