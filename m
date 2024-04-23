From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Tue, 23 Apr 2024 10:26:59 +0000
Message-ID: <302147.c2071953160@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2071953160
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you set copy_directories (= plugin/after/doc...) today ? 

It defaults to adding the rtp directories if they exist (if you leave the input empty).

> isn't there a neovim input already ?

No. I decided to cater to neovim plugins by default, making it possible to disable neovim specific behaviour by setting the inputs explicitly.
