From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 18:15:36 +0000
Message-ID: <330917.c2265908157@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265908157
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw I wasn't trying to imply that the Zen packages are abandoned, I wasn't sure what their status was but honestly I should've looked.

I am not sure about other custom kernels but I think Zen/Liquorix is one of the best maintained custom kernels in nixpkgs, considering the excellent work @JerrySM64 does to keep it up to date and me to sync the configuration with upstream.

However, I am not completely against removing it if all other custom kernels are removed. From my own testing it seems those custom kernels bring more problems than actual benefits, and if we have only one "meme" kernel only in its place it may be best for maintenance purposes.
