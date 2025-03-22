From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: ModuleNotFoundError: No module named 'nacl' when using keepassxc userscript
Date: Sat, 22 Mar 2025 07:07:03 +0000
Message-ID: <391793.c2745103943@nixpkgs.nixlore.dev>
In-Reply-To: <391793@nixpkgs.nixlore.dev>
References: <391793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391793#issuecomment-2745103943
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pynacl is already in the PYTHONPATH of qutebrowser and this userscript is also built-in.
I'm not sure what you're doing: it seems like you downloaded it from a third-party repository and placed it in your home. If that's the case, It's surely not going to work.

Try to just add this to your config: `config.bind('something', 'spawn --userscript qute-keepassxc')`.
