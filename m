From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hebrew spell checker on gnome apps only
Date: Fri, 29 Mar 2024 09:46:08 +0000
Message-ID: <299924.c2026960220@nixpkgs.nixlore.dev>
In-Reply-To: <299924@nixpkgs.nixlore.dev>
References: <299924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299924#issuecomment-2026960220
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @K900 I could solve my issue, not linked at all to everything I wrote but the fact that I needed to install aspell dictionary and not just hunspell one
```
hunspellDicts.fr-any
aspellDicts.fr
```
solved it!
I still have hebrew too so I'm in the same situation as https://github.com/NixOS/nixpkgs/issues/152981 now but I'll live with this hebrew dictionary option in the list (even though I don't need it at all).
