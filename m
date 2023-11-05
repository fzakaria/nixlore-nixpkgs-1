From: "gfsd3v" <gfsd3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 23:20:47 +0000
Message-ID: <261103.c1793879431@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1793879431
X-GitHub-Login: gfsd3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

everything worked perfectly, even when I copied my custom config into the lunarvim directory, truly amazing, great job 👏 

not sure if is needed, but I had to add `gnumake` to my pkgs bc is a dependency of `nvim-telescope/telescope-fzf-native.nvim`, which I believe to be a core package for lunarvim features, maybe worth to add it. Thanks again 💚
