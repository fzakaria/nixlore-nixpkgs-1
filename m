From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: add NSS library path to fix certificate manager
Date: Mon, 08 Jul 2024 09:34:54 +0000
Message-ID: <312664.c2213523981@nixpkgs.nixlore.dev>
In-Reply-To: <312664@nixpkgs.nixlore.dev>
References: <312664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312664#issuecomment-2213523981
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @CMCDragonkai, what's your thoughts on this change?
I was considering to make this library addition conditional (something like `enableNss`), but it should not be too big deal to just include it every time since it is used by other common desktop packages already.
