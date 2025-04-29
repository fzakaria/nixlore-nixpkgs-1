From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-fhs: init
Date: Tue, 29 Apr 2025 14:56:07 +0000
Message-ID: <334032.c2839240109@nixpkgs.nixlore.dev>
In-Reply-To: <334032@nixpkgs.nixlore.dev>
References: <334032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334032#issuecomment-2839240109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am one the same page as teto. Currently the wrapper is very thin and doesn't even have any neovim specific options or guides or helps you in any way. It is very easy to replace programs.neovim.package
 with this wrapper in your own config.
