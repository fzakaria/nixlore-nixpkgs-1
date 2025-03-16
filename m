From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sun, 16 Mar 2025 14:41:01 +0000
Message-ID: <372911.c2727477000@nixpkgs.nixlore.dev>
In-Reply-To: <372911@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#issuecomment-2727477000
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied changes squashed.

Version 1.9.6 does not build with go>= 1.24 as there is a change to the path of `wasm_exec.js`.

There seems to have been quite a few breaking changes in master since 1.9.6, so I think I will wait till the next release to fix it all up.
