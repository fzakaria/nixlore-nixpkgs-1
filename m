From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-rtoml: init 0.2
Date: Fri, 03 Nov 2023 05:45:33 +0000
Message-ID: <265067.c1791919890@nixpkgs.nixlore.dev>
In-Reply-To: <265067@nixpkgs.nixlore.dev>
References: <265067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265067#issuecomment-1791919890
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @mrcjkb https://github.com/scr1pt0r/lua-rtoml is private or it is deleted, I've fetched the sources from luarocks and created my fork with minor changes, see https://github.com/lblasc/lua-rtoml

I'm happy evaluate/switch to toml-edit when this functionality is added :)

Please be aware that this library is only 28 lines of rust code! I believe is worth including in nixpkgs.

All lua toml libraries have some uniqueness, and depending on the project, they can be more or less fitting:

`lua-rtoml` - simple lua rust binding to toml crate
`lua-toml` - lua implementation of toml encoder/decoder (incomplete)
`toml` - lua bindings to toml++ 
`toml-edit` - parse toml while preserving comments, spaces and relative order of items
