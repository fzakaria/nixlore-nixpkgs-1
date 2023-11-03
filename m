From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-rtoml: init 0.2
Date: Fri, 03 Nov 2023 08:29:42 +0000
Message-ID: <265067.c1792041082@nixpkgs.nixlore.dev>
In-Reply-To: <265067@nixpkgs.nixlore.dev>
References: <265067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265067#issuecomment-1792041082
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've fetched the sources from luarocks and created my fork with minor changes

I see. In that case, you may want to contact @scr1pt0r to have `lua-rtoml` removed from the luarocks.org root manifest, so you can add your fork. It's not strictly necessary for this PR to be merged, but the package on luarocks.org is be broken without the source repo. So libraries that depend on it will fail to build without Nix.
An alternative option would be to rename your fork (e.g. to `rtoml-lua`) so that you can publish it to luarocks.org if @scr1pt0r doesn't remove his version.

> I'm happy evaluate/switch to toml-edit when this functionality is added
> 
> Please be aware that this library is only 28 lines of rust code! I believe is worth including in nixpkgs.

That's not what "join forces" means 😅. I think we have a misunderstanding.
We're not trying to dissuade anyone from adding your fork to nixpkgs. We were suggesting you contribute the missing functionality to `toml-edit` or vice versa (`toml-edit` is also a lua binding to the `toml` create that also uses `mlua` and is written in Rust).. Again, that's entirely up to you. I'm happy to see this merged as well.
