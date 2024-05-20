From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trouble using zsh plugins
Date: Mon, 20 May 2024 15:17:16 +0000
Message-ID: <268985.c2120670214@nixpkgs.nixlore.dev>
In-Reply-To: <268985@nixpkgs.nixlore.dev>
References: <268985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268985#issuecomment-2120670214
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gashmore1 i can reproduce with `powerlevel10k` as well yeah, even when explicitly installing the packages. `programs.zsh.oh-my-zsh.plugins` appears to work with their [listed plugins](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins), so that one might be expected behavior.
not sure about `programs.zsh.plugins` tho.
