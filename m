From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] decent-sampler: init at 1.9.4
Date: Wed, 20 Dec 2023 07:53:04 +0000
Message-ID: <273059.c1864017865@nixpkgs.nixlore.dev>
In-Reply-To: <273059@nixpkgs.nixlore.dev>
References: <273059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273059#issuecomment-1864017865
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't stress about it @adam248, we've all been there https://github.com/NixOS/nixpkgs/pull/242616#issuecomment-1628694947 😅

Yup same here :see_no_evil: 
In my personal workflow, which might not work for you, I use `git commit --amend` which is a git feature that says hey this commit fixes something from the previous commit. And then you can do `git rebase -i --autosquash` and it automatically squashes all the amended commits into the original one. And if you want to learn more about git in a somewhat playfull way I can recommend https://ohmygit.org/ which is a open source game trying to teach git.
