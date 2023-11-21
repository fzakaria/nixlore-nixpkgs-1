From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata: eBPF Support Hard-Coded to be Disabled?
Date: Tue, 21 Nov 2023 22:37:50 +0000
Message-ID: <269059.c1821811191@nixpkgs.nixlore.dev>
In-Reply-To: <269059@nixpkgs.nixlore.dev>
References: <269059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269059#issuecomment-1821811191
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is pretty much what happened after the `libjudy` change, if it can't be cross-compiled then marking it as broken for those builds is expected. Perhaps someone reviewing the change will suggest a way to fix it anyway.
