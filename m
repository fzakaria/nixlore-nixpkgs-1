From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: gcc12 always first in PATH when `nix-shell -p gcc11` or `nix-shell -p gcc13`
Date: Tue, 23 Jan 2024 16:32:40 +0000
Message-ID: <283248.c1906450498@nixpkgs.nixlore.dev>
In-Reply-To: <283248@nixpkgs.nixlore.dev>
References: <283248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283248#issuecomment-1906450498
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize. It also doesn't work with older nixpkgs#23.11 versions. Turns out I was mixing this up in my memory with situations where I got gcc13 from `shell.nix` - which works indeed.

In fact, `nix-shell -p gcc13` never worked as expected.

Do you know these moments when you are 100% sure something worked two weeks ago, you try to reproduce it and then you are like: "what the heck is going on?!" 😅
