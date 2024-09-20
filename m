From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cursor: MODULE_NOT_FOUND error
Date: Fri, 20 Sep 2024 15:50:00 +0000
Message-ID: <343229.c2364032253@nixpkgs.nixlore.dev>
In-Reply-To: <343229@nixpkgs.nixlore.dev>
References: <343229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343229#issuecomment-2364032253
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more questions:
1. Which Vim plugin are you using? (The most downloaded one Vim 1.28.1 has the identifier `vscodevim.vim`.
2. What feature isn't working in Vim? 
3. When you click on the gear icon next to the extension's name, is there any error message there?

When I try it, I see a slightly different set of error messages but the editor still works. I suspect, as you do, that something about the vim extension is triggering the issue. 

P.S. Do either of these look like your bug?
1.https://forum.cursor.com/t/cmd-k-is-unusable-when-undoing-using-vim/13253
2. https://forum.cursor.com/t/vim-mode-holding-a-key-to-repeat-increases-lag-the-longer-cursor-is-open/7038
