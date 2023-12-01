From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve source highlighting
Date: Fri, 01 Dec 2023 22:41:41 +0000
Message-ID: <271495.c1836875436@nixpkgs.nixlore.dev>
In-Reply-To: <271495@nixpkgs.nixlore.dev>
References: <271495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271495#issuecomment-1836875436
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What options do we have for a "regular" package?

we don't currently have a package for highlight.js available, only this specialized vendored version. it might be nice to package the full distribution of highlight.js and integrate that into nrd directly rather than bolting it on and just crossing claws that whatever highlighter the caller of nrd is using will accept the code nrd generates. definitely future work though, that one :)
