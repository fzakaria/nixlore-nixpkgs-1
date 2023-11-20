From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: make auto-refresh run (and work)
Date: Mon, 20 Nov 2023 10:06:23 +0000
Message-ID: <261993.c1818738076@nixpkgs.nixlore.dev>
In-Reply-To: <261993@nixpkgs.nixlore.dev>
References: <261993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1818738076
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now running into

```
fwupdmgr[3240541]: failed to download file: Could not resolve host: cdn.fwupd.org
```

when my laptop wakes from suspend.
