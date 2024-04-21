From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use stripJavaArchivesHook in trivial cases
Date: Sun, 21 Apr 2024 20:45:52 +0000
Message-ID: <297566.c2068193048@nixpkgs.nixlore.dev>
In-Reply-To: <297566@nixpkgs.nixlore.dev>
References: <297566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297566#issuecomment-2068193048
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd hope that keeping N changes to unrelated packages in N commits should be acceptable…

oh the amount of times i've gotten pushback because of that.

Result of `nixpkgs-review pr 297566` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- arduino
- arduino-core
- arduino-core-unwrapped
- octavePackages.arduino
- openrocket
- processing
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- teensyduino
- xtreemfs
