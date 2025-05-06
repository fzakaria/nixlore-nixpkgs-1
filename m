From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-dbee: fix update script
Date: Tue, 06 May 2025 07:55:23 +0000
Message-ID: <404578.c2853604958@nixpkgs.nixlore.dev>
In-Reply-To: <404578@nixpkgs.nixlore.dev>
References: <404578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404578#issuecomment-2853604958
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why `vimPlugins.nvim-dbee` doesn't build now

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xbgjai6qpfy6cgp6nnvlsrhlaf3wv0lj-source
source root is dbee
chmod: cannot access 'dbee': No such file or directory
```

Even though `/nix/store/xbgjai6qpfy6cgp6nnvlsrhlaf3wv0lj-source/dbee` exists

EDIT: oh right `sourceRoot` should be `${src.name}/dbee`
