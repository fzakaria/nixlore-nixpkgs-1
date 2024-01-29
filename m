From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.20.8 -> 0.20.9
Date: Mon, 29 Jan 2024 10:50:31 +0000
Message-ID: <284045.c1914436529@nixpkgs.nixlore.dev>
In-Reply-To: <284045@nixpkgs.nixlore.dev>
References: <284045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284045#issuecomment-1914436529
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polarmutex would you mind retargeting staging please ? 
neovim 's HEAD bumped the requirement to use this version so I would like to fix neovim's flake:
https://github.com/neovim/neovim/blob/4f788f78f8b2d59a76b1a54a40af0c478eb3f929/cmake.deps/deps.txt#L60
