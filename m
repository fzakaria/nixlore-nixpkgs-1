From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sun, 09 Jun 2024 13:07:35 +0000
Message-ID: <317737.c2156596199@nixpkgs.nixlore.dev>
In-Reply-To: <317737@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#issuecomment-2156596199
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> change looks good to me sans merge conflict. tested on master for x64 linux / darwin and seems good. minor nit would be to zero initialize `info = {0};` and `func = NULL;` for paranoia.

I fixed the merge conflict and updated the patch to zero-initialize `info` and `func`.
