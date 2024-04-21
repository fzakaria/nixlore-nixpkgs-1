From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Sun, 21 Apr 2024 16:34:35 +0000
Message-ID: <302147.c2068128065@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2068128065
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to enable the test only for lua5.1 else it would fail for missing dependencies. I haven't looked much into it, I suppose since lua is the interpreter, it might be looking in the wrong folders (eg with "5.1" in its paths) while the installed dependencies are named "5.3" and so on. Perfection being the enemy of good, let's improve this incrementally. Merging once darwin is confirmed to work

🤔 Maybe neovim plugins shouldn't have lua > 5.1 listed as supported?
