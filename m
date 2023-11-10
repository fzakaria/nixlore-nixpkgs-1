From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: make auto-refresh run (and work)
Date: Fri, 10 Nov 2023 05:16:09 +0000
Message-ID: <261993.c1805101493@nixpkgs.nixlore.dev>
In-Reply-To: <261993@nixpkgs.nixlore.dev>
References: <261993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1805101493
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and actually I can reproduce it myself, the error I get when I set `StandardError = inherit` is

```
fwupdmgr[439074]: Failed to connect to daemon: The connection is closed
```

This is from `journalctl -u fwupd-refresh -e`
