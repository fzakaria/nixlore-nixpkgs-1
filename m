From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: Conditionalize `depsTargetTargetPropagated`
Date: Sun, 03 Nov 2024 16:12:19 +0000
Message-ID: <353237.c2453481293@nixpkgs.nixlore.dev>
In-Reply-To: <353237@nixpkgs.nixlore.dev>
References: <353237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353237#issuecomment-2453481293
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the propagation needed for in the first place?

https://github.com/NixOS/nixpkgs/blob/0ab7357f140b4df44c4d5f3f6ab0af32a957c628/pkgs/development/libraries/gobject-introspection/wrapper.nix#L12

https://github.com/NixOS/nixpkgs/blob/0ab7357f140b4df44c4d5f3f6ab0af32a957c628/pkgs/development/libraries/gobject-introspection/wrapper.nix#L71

We also did it so we have to add gobject-introspection to only one dependency attribute at a time

Yeah its a hack but so far it's been working quite well invisibly.

The girs running by emulator might also have looked for something targetOffset but I do not remember https://github.com/NixOS/nixpkgs/blob/0ab7357f140b4df44c4d5f3f6ab0af32a957c628/pkgs/development/libraries/gobject-introspection/wrapper.nix#L61
