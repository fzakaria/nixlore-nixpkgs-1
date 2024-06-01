From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 08:34:23 +0000
Message-ID: <316230.c2143361861@nixpkgs.nixlore.dev>
In-Reply-To: <316230@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#issuecomment-2143361861
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The first thing of many Emacs users after their system boots is to open an Emacs frame.

Okay, I get it now. If i'm using vterm in Emacs instead of a separate terminal, i'd also expect the editor window to be reused (like, a new tab or buffer). That's understandable.

> options to set flags

Yup, that also sounds fair.

---

Okay, while i was typing, i decided i'll reduce the PR to only having ALTERNATIVE_EDITOR toggleable
