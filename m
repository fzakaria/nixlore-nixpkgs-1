From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Sun, 02 Feb 2025 19:30:56 +0000
Message-ID: <378176.c2629524732@nixpkgs.nixlore.dev>
In-Reply-To: <378176@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#issuecomment-2629524732
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the editor: I realized that the “main” editor is what you can open from within 0AD, and that one looks like it’s working fine for me. The error I mentioned occurs when launching the `ActorEditor` binary, which shows the following:

> 19:23:42: can't open file 'ICON_ActorEditor' (error 2: No such file or directory)
> 19:23:42: Failed to load image from file "ICON_ActorEditor".

It looks like this actor editor is a minor part of the functionality anyway and [according to the wiki](https://gitea.wildfiregames.com/0ad/0ad/wiki/Actor_Editor) it is broken on Linux & MacOS, so I guess it’s not that essential?
