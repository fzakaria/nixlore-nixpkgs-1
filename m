From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: propagate wayland
Date: Mon, 02 Dec 2024 18:04:04 +0000
Message-ID: <359559.c2512311297@nixpkgs.nixlore.dev>
In-Reply-To: <359559@nixpkgs.nixlore.dev>
References: <359559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359559#issuecomment-2512311297
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that qtwayland's cmake config requires libwayland to be installed (as it marks QtWaylandCompositor as not found due to those errors) and the right fix would be to move `wayland` from `buildInputs` to `propagatedBuildInpus` of qtwayland.
