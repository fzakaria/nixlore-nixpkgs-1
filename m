From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bsd games fish package overlap with fish-shell
Date: Mon, 13 Jan 2025 12:17:49 +0000
Message-ID: <372343.c2586954070@nixpkgs.nixlore.dev>
In-Reply-To: <372343@nixpkgs.nixlore.dev>
References: <372343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372343#issuecomment-2586954070
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I don't know whether `bsdgames` `fish` has any useful parameters — it is probably `writeScriptBin "gofish" ''${bsdgames}/bin/fish "$@"''` if yes)
