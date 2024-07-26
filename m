From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiProlog: 9.2.5 -> 9.2.6, update dependencies
Date: Fri, 26 Jul 2024 11:40:10 +0000
Message-ID: <329891.c2252580570@nixpkgs.nixlore.dev>
In-Reply-To: <329891@nixpkgs.nixlore.dev>
References: <329891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329891#issuecomment-2252580570
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My pleasure @matko. Your reasoning it fine with me, I like the new flags as they document better the intent, I was originally proposing to leave in `extraLibraries` (in addition to your flags) to help users that need a different library and are not aware of the `buildInputs` trick you mentioned. In retrospect, I like your `buildInputs` solution better (especially if we left it in a comment for the less expert user)

I don't recall the exact problem for which I needed emacs to be included there, maybe it's not needed anymore? I will check at some point when I return home.

In any case, I just wanted to offer a perspective of why that `extraLibraries` is there, I'm not dying on this hill either :joy:, you can merge either way. Also, you could add yourself to the maintainers of the package if you want, it could be nice if others could ask you for reviews!
