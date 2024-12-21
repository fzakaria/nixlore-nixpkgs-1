From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ruby_3_3`: LoadError: linked to incompatible libruby-3.3.4.so.3.3
Date: Sat, 21 Dec 2024 22:12:41 +0000
Message-ID: <343922.c2558253866@nixpkgs.nixlore.dev>
In-Reply-To: <343922@nixpkgs.nixlore.dev>
References: <343922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343922#issuecomment-2558253866
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean `~/.local/share/gem` right? Yes it is good now. Thank you.

I think it is because some files there are linked to libraries that no longer exist in /nix/store after a GC.
