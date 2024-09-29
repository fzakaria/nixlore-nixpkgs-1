From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Sun, 29 Sep 2024 18:24:10 +0000
Message-ID: <340707.c2381452772@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2381452772
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the automatic update, I still have doubts 😅 . Without the `updateScript`, this command fails:

```
nix-shell maintainers/scripts/update.nix --argstr package gmt
```

Are you sure it works for non-python packages?  Because I know python packages get an automatic `passthru.updateScript` somewhere (I could find the exact line), but AFAIK not the others. Maybe I'm misunderstanding how ofborg detects these updates though. Do you know how it does?

> OK I see. Do you approve the changes? I don't expect the maintainers to respond, as they don't seem to care that their package was broken for more then a month.

It seems fine, but @sikmir is the current maintainer and has already participated in this thread 😆 So I let him approve... 

For the maintainer change, we can see later if @sikmir approves to have this under the whole geospatial team (which he is part of ).
