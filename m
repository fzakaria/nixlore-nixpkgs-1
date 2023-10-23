From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spell-checking does not work
Date: Mon, 23 Oct 2023 02:57:49 +0000
Message-ID: <262764.c1774355598@nixpkgs.nixlore.dev>
In-Reply-To: <262764@nixpkgs.nixlore.dev>
References: <262764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262764#issuecomment-1774355598
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well well well, I am stupid. I got it to work, after reading github issues, and such, I discovered that adding the dictionary packages (aka hunspellDicts.en_US and aspell.en) to the packages list (in my case, home.packages) is enough to have them installed and working with whatever programs use them. Wow.
