From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I add a new tree sitter grammar
Date: Sun, 22 Sep 2024 18:39:51 +0000
Message-ID: <343758.c2366911745@nixpkgs.nixlore.dev>
In-Reply-To: <343758@nixpkgs.nixlore.dev>
References: <343758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2366911745
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skimmed the updater python script and I am relatively sure it only
supports pulling from github based repos. My original intention before
filing this issue was to  see if it was easy enough to add a new
grammar, but it happens to be that the community of that language is
github-averse (hare-lang which is mostly on sourcehut or personal
repos).

Since it doesn't fit my use case I probably won't be playing with this
soon, and I don't want to write docs for something I haven't used.
Perhaps the wider issue is to allow grammars to be added as full
derivations rather than JSON inputs to a python script. Maybe a
`stdenv.mkTreesitGrammar` needs to exist.

On Sun, Sep 22, 2024 at 1:21 PM Matthieu Coudron
***@***.***> wrote:
>
> I think you just need to add the repo you are interested in to pkgs/development/tools/parsing/tree-sitter/update.nix. An easy way to find out is to see how previous users have done. Look into past PRs, search git log for tree sitter grammar additions and so on
>
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you authored the thread.Message ID: ***@***.***>



-- 
Soham Gumaste
***@***.***
