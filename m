From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Why are some Nerd Font packages separate from the namespace?
Date: Tue, 03 Dec 2024 15:53:34 +0000
Message-ID: <361462.c2514946622@nixpkgs.nixlore.dev>
In-Reply-To: <361462@nixpkgs.nixlore.dev>
References: <361462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361462#issuecomment-2514946622
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nerd-fonts package set is generated from the official repository of nerd fonts, rather than being added manually one by one. For leaf packages that do not necessarily share version, src or other information, we should prioritize putting them at top-level to avoid difficulties in package maintenance and overrides.

We used to have some package sets from the same publisher that didn't necessarily strictly share versions. We are removing unnecessary parts of them, such as gnome and cinnamon.

CC @rc-zb. It depends on how you would like to treat them.
