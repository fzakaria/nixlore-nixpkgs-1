From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 18:53:09 +0000
Message-ID: <380691.c2660047944@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2660047944
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can no longer update by plugin name
> 
> Easy fix, it's just that I don't want another huge commit in this PR (removing all `https://github.com` from the input file)
> 

Not sure I understand this response. I don't think that' what the fix should entail? We could be looking up a plugin by name and getting the metadata necessary to update it to pass to the script, no? I wouldn't be a fan of removing important information about plugins from the input file just because the third party library doesn't understand fetching other sources atm. 

> > Doesn't update tree-sitter-grammars anymore
> > The only one that really hurts is the tree-sitter update imo
> 
> As I said, I will rewrite treesitter updater to nupd as well

I understand that this is a big in process transformation, but you are proposing replacing a current system with a new system with less features instead of fixing the existing breakage. It's important to outline effects of what the request being fulfilled will have. It doesn't mean we can't continue, it just helps to make it obvious so we know how to proceed.
