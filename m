From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-gtk-theme: 2024-02-26 -> 2024-05-01
Date: Wed, 01 May 2024 16:58:03 +0000
Message-ID: <308240.c2088765562@nixpkgs.nixlore.dev>
In-Reply-To: <308240@nixpkgs.nixlore.dev>
References: <308240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308240#issuecomment-2088765562
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, is there any release blocker for LXQt or Lumina?

There are two bug reports for pcmanfm-qt, running outside of LXQt:
- https://github.com/NixOS/nixpkgs/issues/306366
- https://github.com/NixOS/nixpkgs/issues/306741

The first is not exclusive to pcmanfm-qt, as there are other Qt applications suffering from the same problem. It seems to be a Qt packaging problem in nixpkgs.

Lumina is not updated in upstream for some time, but it still works.

So, there is no release blocker for LXQt or Lumina.
