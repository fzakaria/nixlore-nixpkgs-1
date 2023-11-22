From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovimUnstable: add appName option
Date: Wed, 22 Nov 2023 07:08:42 +0000
Message-ID: <268412.c1822222001@nixpkgs.nixlore.dev>
In-Reply-To: <268412@nixpkgs.nixlore.dev>
References: <268412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268412#issuecomment-1822222001
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> by "an alias" do you refer to `ln -s $out/bin/nvim $out/bin/${appName}` ? I would put it in a fixupPhase. `mv bin/nvim bin/${appName}` for instance. The `nvim` executable must disappear if you create an appname version of it else you will get "nvim" collisions (you might have some for the providers too, I had not put #190812 in case someone relied on those but we might be able to remove them).

Makes sense. I'll close this and add a section to the docs in a separate PR.
