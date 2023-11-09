From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Thu, 09 Nov 2023 17:06:35 +0000
Message-ID: <265653.c1804220495@nixpkgs.nixlore.dev>
In-Reply-To: <265653@nixpkgs.nixlore.dev>
References: <265653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265653#issuecomment-1804220495
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit tricky because they don't have a package-lock.json, they use a [pnpm-lock.yaml](https://github.com/cloudflare/workers-sdk/blob/main/pnpm-lock.yaml)
