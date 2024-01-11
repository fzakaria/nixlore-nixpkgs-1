From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: init at 0.5.4
Date: Thu, 11 Jan 2024 08:49:12 +0000
Message-ID: <279958.c1886644467@nixpkgs.nixlore.dev>
In-Reply-To: <279958@nixpkgs.nixlore.dev>
References: <279958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279958#issuecomment-1886644467
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@slam-bert I forgot that in the by-name tree the file needs to be named `package.nix` instead of `default.nix`. That's why the CI is failing.
