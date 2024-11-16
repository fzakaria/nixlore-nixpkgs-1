From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 17:34:35 +0000
Message-ID: <354535.c2480678094@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2480678094
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mkdir seems to have been added in [aa5646f](https://github.com/NixOS/nixpkgs/commit/aa5646ff3b45bb04fbc9b56c7e88263623308455).

I tried to build `runInLinuxVM (samba)`, but it doesn't even build for me.

Having a fix for a very specific package in that place without a comment explaining why... seems entirely wrong. I think we should just remove the `mkdir`.
