From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Fri, 11 Jul 2025 20:11:05 +0000
Message-ID: <424406.c3063665086@nixpkgs.nixlore.dev>
In-Reply-To: <424406@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#issuecomment-3063665086
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Mystery solved, I did miss something obvious in the upstreams `server.mk`. I'll try and get that fixed up so that file removal can be squashed.~

EDIT: Unfortunately the [templ](github.com/a-h/templ) tool used by the project is pinned to a older version than nixpkgs has, so I'll need to come up with something to fix that up.

EDIT2: Fixed it by hardcoding the required templating binary into the build.
