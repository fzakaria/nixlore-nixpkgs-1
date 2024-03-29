From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hebrew spell checker on gnome apps only
Date: Fri, 29 Mar 2024 09:05:53 +0000
Message-ID: <299924.c2026914202@nixpkgs.nixlore.dev>
In-Reply-To: <299924@nixpkgs.nixlore.dev>
References: <299924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299924#issuecomment-2026914202
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could really be linked to https://github.com/NixOS/nixpkgs/issues/152981 as I found out that, in` /nix/store/`,  I have : 
- hunspell
- aspell
so far so good but also
- hspell
- pygtkspellcheck

I'll try to look for the app that install pygtkspellcheck and try to uninstall it and see if it solves the issue.
Question I have now is, how do I know what app is using pygtkspellcheck on my computer?
