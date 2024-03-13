From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spell checking broken in Tuba 0.6.3
Date: Wed, 13 Mar 2024 20:26:47 +0000
Message-ID: <295026.c1995685618@nixpkgs.nixlore.dev>
In-Reply-To: <295026@nixpkgs.nixlore.dev>
References: <295026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295026#issuecomment-1995685618
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll probably add something like `i18n.spellCheck` and set it to true for usual desktop environments. But the problem now is that the name of these language packs do not correspond to the locale, so more work still needs to be done.
