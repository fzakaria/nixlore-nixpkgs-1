From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_lqx
Date: Mon, 13 May 2024 15:04:28 +0000
Message-ID: <311365.c2107902326@nixpkgs.nixlore.dev>
In-Reply-To: <311365@nixpkgs.nixlore.dev>
References: <311365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311365#issuecomment-2107902326
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zen seems to be building, it just copied from the binary cache instead of attempting to build (like LQX was doing)

So as it's supposed to. Interesting. 

Why does the binary cache not have the Liquorix one then? Because it can't build it, I know. The question, I'm having is why does Liquorix fail in the first place? It basically is the same except for additional (unrelated) tweaks.

@thiagokokada do you know what's going on here?
