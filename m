From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: updateScript: use upstream declarations and website generation scripts rather than parsing the website
Date: Sun, 22 Dec 2024 13:47:39 +0000
Message-ID: <365900.c2558462704@nixpkgs.nixlore.dev>
In-Reply-To: <365900@nixpkgs.nixlore.dev>
References: <365900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365900#issuecomment-2558462704
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this would imply a very specific directory structure with kernel checkouts in it

AFAICT you can just give it a `GIT_REPO` env var that can just simply be `https://git.kernel.org/`.

> It looks like we're not the only people using kernel.org to fetch releases.

Hyrum's Law strikes again...
