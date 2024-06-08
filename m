From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `castxml` binary is broken as it does not correctly link libLLVM
Date: Sat, 08 Jun 2024 00:06:12 +0000
Message-ID: <318055.c2155710639@nixpkgs.nixlore.dev>
In-Reply-To: <318055@nixpkgs.nixlore.dev>
References: <318055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318055#issuecomment-2155710639
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `autoPatchelfHook` fixes it of course, but I don't see an obvious less brutal approach.

adding `llvm` to the `buildInputs` works for me.
