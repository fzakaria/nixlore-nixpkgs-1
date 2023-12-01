From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages with meta.license as string are always considered as free
Date: Fri, 01 Dec 2023 22:19:36 +0000
Message-ID: <269788.c1836856141@nixpkgs.nixlore.dev>
In-Reply-To: <269788@nixpkgs.nixlore.dev>
References: <269788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269788#issuecomment-1836856141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even in old code?

Yes. You cannot yield any lib.warn in the paths that ofborg checks. If the code is technically unused within nixpkgs from the things ofborg checks and may only be triggered by out of tree things, then it is fine.
