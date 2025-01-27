From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Mon, 27 Jan 2025 21:47:37 +0000
Message-ID: <365218.c2616966164@nixpkgs.nixlore.dev>
In-Reply-To: <365218@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#issuecomment-2616966164
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, yes, I can remove the last merge commit by force pushing, I just did that on GitHub to fix a merge conflict.

As for the individual derivations suggested earlier, there could be two other files, `web-app.nix` and `api.nix`, which would then be used via `callPackage`, but I doubt that it is really necessary to split those very few lines in the one package file.

I just wanted to mention this PR on Matrix again, as nothing has happened here for two weeks since I made the post in the already reviewed Discourse thread. And I think this should be ready to be merged.
