From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: add patch to fix stack overrun issue
Date: Thu, 29 May 2025 14:53:46 +0000
Message-ID: <411845.c2919656559@nixpkgs.nixlore.dev>
In-Reply-To: <411845@nixpkgs.nixlore.dev>
References: <411845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411845#issuecomment-2919656559
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE that a package like `file` which so many packages depend upon (see the automatically computed GH labels), should be changed only on the `staging` branch - see also:

https://github.com/NixOS/nixpkgs/blob/b5d5cc769d2987b1a1987c5d16404766a3f431e3/CONTRIBUTING.md?plain=1#L194-L198

> no issue on `24.11`, `file` version `5.45`

The `file` 5.46 release has shown too many issues, and it's nice to add another one to the list. See also:

- https://github.com/NixOS/nixpkgs/pull/407304
- https://github.com/NixOS/nixpkgs/pull/412095

Just today, I got an email that [upstream issue 622](https://bugs.astron.com/view.php?id=622) was resolved. Meaning we might want to do use 5.46, with 2 patches added. However TBH, I'm a bit hesitant.
