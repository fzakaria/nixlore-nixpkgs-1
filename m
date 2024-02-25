From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add withMailUtils option for Emacs
Date: Sun, 25 Feb 2024 12:46:02 +0000
Message-ID: <291017.c1962927594@nixpkgs.nixlore.dev>
In-Reply-To: <291017@nixpkgs.nixlore.dev>
References: <291017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291017#issuecomment-1962927594
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hint for the future: do not modify your own master branch directly. Create a dedicated branch for each contribution:

```sh
git checkout master
git branch emacs-mailutils
git checkout emacs-mailutils
```
