From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.asciicast: fix build
Date: Wed, 06 Mar 2024 01:51:09 +0000
Message-ID: <291604.c1979935173@nixpkgs.nixlore.dev>
In-Reply-To: <291604@nixpkgs.nixlore.dev>
References: <291604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291604#issuecomment-1979935173
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval on Hydra / channel update because `lzma` is an alias, which can't be used internally within `nixpkgs`. Did ofborg succeed to run on this PR? Why does it say 0 rebuilds?
