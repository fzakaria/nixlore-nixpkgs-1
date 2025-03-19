From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: locales are missing from the source tree
Date: Wed, 19 Mar 2025 12:14:00 +0000
Message-ID: <390590.c2736420214@nixpkgs.nixlore.dev>
In-Reply-To: <390590@nixpkgs.nixlore.dev>
References: <390590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390590#issuecomment-2736420214
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that changing stateDir alone should be sufficient to change location where forgejo stores its data.

@emilylange perhaps we should warn on setting of STATIC_ROOT_PATH? It's not clear to me why users would need to change this?

> STATIC_ROOT_PATH: StaticRootPath: Upper level of template and static files path.
