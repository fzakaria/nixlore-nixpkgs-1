From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 21:18:16 +0000
Message-ID: <300287.c2028471044@nixpkgs.nixlore.dev>
In-Reply-To: <300287@nixpkgs.nixlore.dev>
References: <300287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300287#issuecomment-2028471044
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer I think this may still need autoPatchelfHook for some vendored libraries or it will crash on run, but I’ll test and let you know.

Yea, I always call it now. I feel like a `dlopen` sometimes working is better than it always failing?
