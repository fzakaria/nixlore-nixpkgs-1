From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: nixos /var/lib/AccountsService/users/$username file is patched by services.displayManager.preStart
Date: Tue, 30 Apr 2024 21:38:06 +0000
Message-ID: <307993.c2087420227@nixpkgs.nixlore.dev>
In-Reply-To: <307993@nixpkgs.nixlore.dev>
References: <307993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307993#issuecomment-2087420227
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you are right. Looks like it has been that way for [over three years](https://github.com/NixOS/nixpkgs/commit/ad20e87e39749f1b6176f06e8d9bbb653738f020). And other DEs do that too. That is definitely not how the option is intended to be used.

You can neutralize this misuse with `defaultSession = null`, then.
