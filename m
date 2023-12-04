From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-wasm32: merge into rustc
Date: Mon, 04 Dec 2023 16:24:34 +0000
Message-ID: <271494.c1838997484@nixpkgs.nixlore.dev>
In-Reply-To: <271494@nixpkgs.nixlore.dev>
References: <271494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271494#issuecomment-1838997484
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a few of my own projects. One that uses wasm + native seems fine. The other had an error because Binaryen is failing to build but that seems unrelated to this change. So looks good to me. Nice to simplify the packages.
