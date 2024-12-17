From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptyxis: 47.6 -> 47.10
Date: Tue, 17 Dec 2024 02:47:10 +0000
Message-ID: <365671.c2547387813@nixpkgs.nixlore.dev>
In-Reply-To: <365671@nixpkgs.nixlore.dev>
References: <365671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365671#issuecomment-2547387813
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems to break line editing when starting the shell, thus break e.g. ble.sh:

```
ble.sh: ble.sh is not intended to be used with the line-editing mode disabled (--noediting).
bash: shopt: progcomp: invalid shell option name
direnv: unloading
bleopt: command not found
```

Last version doesn't have this issue.
