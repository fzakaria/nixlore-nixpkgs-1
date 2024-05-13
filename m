From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smart-copy-paste-2: init at 0-unstable-2023-11-25
Date: Mon, 13 May 2024 14:45:35 +0000
Message-ID: <311388.c2107822489@nixpkgs.nixlore.dev>
In-Reply-To: <311388@nixpkgs.nixlore.dev>
References: <311388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311388#issuecomment-2107822489
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#mpvScripts.smart-copy-paste-2
> tree result/
 result
└──  share
   └──  mpv
      └──  scripts
         └──  SmartCopyPaste_II.lua
```

Tested also with:

```
mpv --load-scripts --script=./result/share/mpv/scripts/SmartCopyPaste_II.lua /path/to/file_video
```
