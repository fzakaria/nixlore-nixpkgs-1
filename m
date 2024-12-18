From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 3.1.0 -> 3.1.1
Date: Wed, 18 Dec 2024 17:40:25 +0000
Message-ID: <365405.c2551918628@nixpkgs.nixlore.dev>
In-Reply-To: <365405@nixpkgs.nixlore.dev>
References: <365405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365405#issuecomment-2551918628
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ⏩ 1 package marked as broken and skipped:
> 
>     * emulationstation-de

Interesting, this looks like a bug.

Edit: oh no, this is the fact that `freeimage` is marked as unsafe.
